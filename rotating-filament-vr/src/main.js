import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { VRButton } from 'three/addons/webxr/VRButton.js';

import './style.css';
import { FilamentModel } from './filament-model.js';
import { getDisplayGalaxyData } from './filament-data.js';
import { createMist } from './mist.js';
import { GalaxyField } from './galaxy-field.js';
import { VirtualLightRig } from './virtual-light-rig.js';
import { VRPanel } from './vr-panel.js';
import { GalaxyInfoPanel } from './galaxy-info-panel.js';
import { AmbientAudio } from './audio.js';

const ROOM_WIDTH = 4;
const ROOM_HEIGHT = 4;
const ROOM_DEPTH = 8;
const INSTALLATION_SCALE = 0.4;
const BASE_BEAMS_PER_GALAXY = 32;
const NORMAL_BEAM_OPACITY = 0.03;
const DENSE_BEAM_OPACITY = NORMAL_BEAM_OPACITY / 2;

const canvas = document.querySelector('#scene');
const scene = new THREE.Scene();
scene.background = new THREE.Color(0x010107);
scene.fog = new THREE.FogExp2(0x040512, 0.024);

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, alpha: false, powerPreference: 'high-performance' });
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
renderer.setSize(window.innerWidth, window.innerHeight);
renderer.outputColorSpace = THREE.SRGBColorSpace;
renderer.xr.enabled = true;
renderer.xr.setReferenceSpaceType('local-floor');
document.body.appendChild(VRButton.createButton(renderer, { optionalFeatures: ['local-floor'] }));

// XR locomotion/reference frame.  The headset and controllers live inside
// this rig; moving the rig repositions the viewer in the virtual room, while
// tracked head/body motion remains relative to it.
const playerRig = new THREE.Group();
playerRig.name = 'PlayerRig';
scene.add(playerRig);

const camera = new THREE.PerspectiveCamera(62, window.innerWidth / window.innerHeight, 0.03, 80);
camera.position.set(0, 0.3, -4.8);
playerRig.add(camera);

const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.dampingFactor = 0.055;
controls.target.set(0, 0, 0);
controls.minDistance = 0.05;
controls.maxDistance = 14;
controls.update();

const worldRoot = new THREE.Group();
scene.add(worldRoot);

const filamentModel = new FilamentModel({ length: ROOM_DEPTH, baseRadius: 0.88, spatialScale: INSTALLATION_SCALE });
const galaxies = getDisplayGalaxyData();
const mist = createMist({ count: 14000, length: filamentModel.length, radiusScale: INSTALLATION_SCALE });
worldRoot.add(mist.object3D);

const galaxyField = new GalaxyField({ model: filamentModel, galaxies, blobOpacity: 0.55, blobSize: 0.136 });
galaxyField.setBlobsVisible(false);
worldRoot.add(galaxyField.object3D);

let lightRig = new VirtualLightRig({
  galaxies,
  beamsPerGalaxy: BASE_BEAMS_PER_GALAXY,
  gridScale: 1,
  roomWidth: ROOM_WIDTH,
  roomHeight: ROOM_HEIGHT,
  roomDepth: ROOM_DEPTH,
  beamOpacity: NORMAL_BEAM_OPACITY,
  gasFraction: 0.25,
  gasThicknessScale: 1.0,
});
worldRoot.add(lightRig.group);

const state = {
  pausedAtT0: false,
  selectedGalaxyIndex: null,
  speed: 1.0,
  coherence: 0.82,
  mistBrightness: 0.72,
  beamOpacity: NORMAL_BEAM_OPACITY,
  lightGridScale: 1,
  gasFraction: 0.25,
  gasThickness: 1.0,
  blobOpacity: 0.55,
  blobsVisible: false,
  beamsVisible: true,
  fixturesVisible: true,
  skyPlaneFlattened: false,
  soundEnabled: false,
};

function rebuildLightRig(gridScale) {
  const previousRig = lightRig;
  worldRoot.remove(previousRig.group);
  previousRig.dispose();

  lightRig = new VirtualLightRig({
    galaxies,
    beamsPerGalaxy: BASE_BEAMS_PER_GALAXY,
    gridScale,
    roomWidth: ROOM_WIDTH,
    roomHeight: ROOM_HEIGHT,
    roomDepth: ROOM_DEPTH,
    beamOpacity: state.beamOpacity,
    gasFraction: state.gasFraction,
    gasThicknessScale: state.gasThickness,
  });
  lightRig.setBeamsVisible(state.beamsVisible);
  lightRig.setFixturesVisible(state.fixturesVisible);
  lightRig.update(latestGalaxyPositions, galaxyTime);
  worldRoot.add(lightRig.group);
}

const audio = new AmbientAudio();
const clock = new THREE.Clock();
let elapsed = 0;
let galaxyTime = 0;
let latestGalaxyPositions = galaxyField.update(0, 0);
const viewerWorldPosition = new THREE.Vector3();
const viewerLocalPosition = new THREE.Vector3();
lightRig.update(latestGalaxyPositions, 0);

// XR placement is applied once, after the headset pose is available.
// Crucially, the room itself is never moved to follow the headset.
const xrDesiredHead = new THREE.Vector3();
const xrDesiredForward = new THREE.Vector3(0, 0, 1);
const xrHead = new THREE.Vector3();
const xrHeadRotated = new THREE.Vector3();
const xrForward = new THREE.Vector3();
const xrOrientation = new THREE.Quaternion();
const Y_UP = new THREE.Vector3(0, 1, 0);
let xrPlacementPending = false;

const desiredRoot = new THREE.Vector3();
const currentRoot = new THREE.Vector3();
const anchor = new THREE.Vector3();
const cameraForward = new THREE.Vector3();
const viewBox = new THREE.Box3();
const viewSphere = new THREE.Sphere();

function currentGalaxyViewSphere() {
  viewBox.setFromPoints(latestGalaxyPositions);
  viewBox.getBoundingSphere(viewSphere);
  return viewSphere;
}

function galaxyInfoHtml(g) {
  return [
    `<strong>H I ${String(g.id).padStart(2, '0')}</strong>`,
    `Inclination: ${g.inclination.toFixed(1)}°`,
    `θ<sub>sky</sub> (gal rot<sup>n</sup> axis, filament): ${g.thetaSkySpinFilament.toFixed(1)}°`,
  ].join('<br>');
}

function updateHud() {
  document.querySelector('#speedValue').textContent = `${state.speed.toFixed(2)}×`;
  document.querySelector('#coherenceValue').textContent = state.coherence.toFixed(2);
  document.querySelector('#beamOpacityValue').textContent = state.beamOpacity.toFixed(3);
  document.querySelector('#gasFractionValue').textContent = `${Math.round(state.gasFraction * 100)}%`;
  document.querySelector('#gasThicknessValue').textContent = `${state.gasThickness.toFixed(2)}×`;
  document.querySelector('#blobOpacityValue').textContent = state.blobOpacity.toFixed(2);
  document.querySelector('#toggleBeams').classList.toggle('active', state.beamsVisible);
  document.querySelector('#toggleFixtures').classList.toggle('active', state.fixturesVisible);
  document.querySelector('#toggleBlobs').classList.toggle('active', state.blobsVisible);
  document.querySelector('#toggleSound').classList.toggle('active', state.soundEnabled);

  const densityButton = document.querySelector('#toggleLightDensity');
  if (densityButton) {
    const dense = state.lightGridScale === 1.5;
    densityButton.classList.toggle('active', dense);
    densityButton.textContent = dense
      ? '1.5× lights per dimension: on'
      : '1.5× lights per dimension: off';
  }

  const resetButton = document.querySelector('#resetGalaxiesT0');
  resetButton.textContent = state.pausedAtT0 ? 'start rotation' : 'reset galaxies to t = 0';
  resetButton.classList.toggle('active', state.pausedAtT0);

  const skyButton = document.querySelector('#toggleSkyPlane');
  skyButton.classList.toggle('active', state.skyPlaneFlattened);
  skyButton.textContent = state.skyPlaneFlattened
    ? 'restore 3D depth'
    : 'project to sky plane (x = 0)';
}

function queueXRPlacement(headPosition, forwardDirection) {
  xrDesiredHead.copy(headPosition);
  xrDesiredForward.copy(forwardDirection);
  xrDesiredForward.y = 0;
  if (xrDesiredForward.lengthSq() < 1e-6) xrDesiredForward.set(0, 0, 1);
  xrDesiredForward.normalize();
  xrPlacementPending = true;
}

function queueXRViewPreset() {
  const sphere = currentGalaxyViewSphere();
  // The only view mode in v0.29: deterministic entrance 0.8 m before the
  // front wall, looking down the room's +z axis.
  queueXRPlacement(
    new THREE.Vector3(sphere.center.x, 0, lightRig.minZ - 0.8),
    new THREE.Vector3(0, 0, 1),
  );
}

function applyPendingXRPlacement(frame) {
  if (!renderer.xr.isPresenting || !xrPlacementPending || !frame) return;

  // Read the raw Quest viewer pose directly in the local-floor reference
  // space. This avoids depending on whatever transform the desktop camera had
  // before XR started.
  const referenceSpace = renderer.xr.getReferenceSpace();
  if (!referenceSpace) return;
  const pose = frame.getViewerPose(referenceSpace);
  if (!pose) return;

  const p = pose.transform.position;
  const q = pose.transform.orientation;
  xrHead.set(p.x, p.y, p.z);
  xrOrientation.set(q.x, q.y, q.z, q.w);
  xrForward.set(0, 0, -1).applyQuaternion(xrOrientation);
  xrForward.y = 0;
  if (xrForward.lengthSq() < 1e-6) xrForward.set(0, 0, -1);
  xrForward.normalize();

  const currentYaw = Math.atan2(xrForward.x, xrForward.z);
  const desiredYaw = Math.atan2(xrDesiredForward.x, xrDesiredForward.z);
  const yawDelta = desiredYaw - currentYaw;

  playerRig.rotation.set(0, yawDelta, 0);
  xrHeadRotated.copy(xrHead).applyAxisAngle(Y_UP, yawDelta);

  // local-floor reports the real headset height above the user's physical
  // floor. Map that physical floor directly to the installation floor: the
  // rig's Y is fixed at minY, so a 1.68 m headset remains 1.68 m above the
  // virtual floor. Only x/z are recentered by the view preset.
  playerRig.position.set(
    xrDesiredHead.x - xrHeadRotated.x,
    lightRig.minY,
    xrDesiredHead.z - xrHeadRotated.z,
  );
  playerRig.updateMatrixWorld(true);

  xrPlacementPending = false;
}

function applyViewPreset() {
  if (renderer.xr.isPresenting) {
    queueXRViewPreset();
    return;
  }

  const sphere = currentGalaxyViewSphere();
  controls.enabled = true;
  camera.position.set(
    sphere.center.x,
    sphere.center.y + 0.30,
    lightRig.minZ - 0.8,
  );
  controls.target.set(sphere.center.x, sphere.center.y, sphere.center.z);
  controls.update();
}

const GALAXY_PICK_ANGLE = THREE.MathUtils.degToRad(5);
const GALAXY_PICK_COS = Math.cos(GALAXY_PICK_ANGLE);
const galaxyPickOrigin = new THREE.Vector3();
const galaxyPickDirection = new THREE.Vector3();
const galaxyPickWorld = new THREE.Vector3();
const galaxyPickVector = new THREE.Vector3();
const controllerRotation = new THREE.Matrix4();
const desktopPickRaycaster = new THREE.Raycaster();
const desktopPickNdc = new THREE.Vector2();

function pickGalaxyFromRay(origin, direction) {
  worldRoot.updateWorldMatrix(true, false);
  galaxyPickDirection.copy(direction).normalize();
  let bestIndex = -1;
  let bestCos = GALAXY_PICK_COS;

  for (let i = 0; i < latestGalaxyPositions.length; i++) {
    galaxyPickWorld.copy(latestGalaxyPositions[i]);
    worldRoot.localToWorld(galaxyPickWorld);
    galaxyPickVector.copy(galaxyPickWorld).sub(origin);
    const distance = galaxyPickVector.length();
    if (distance <= 1e-6) continue;
    galaxyPickVector.multiplyScalar(1 / distance);
    const alignment = galaxyPickDirection.dot(galaxyPickVector);
    if (alignment >= bestCos) {
      bestCos = alignment;
      bestIndex = i;
    }
  }
  return bestIndex;
}

function showDesktopGalaxyInfo(index, clientX, clientY) {
  state.selectedGalaxyIndex = index;
  const g = galaxies[index];
  const card = document.querySelector('#galaxyInfoCard');
  document.querySelector('#galaxyInfoContent').innerHTML = galaxyInfoHtml(g);
  card.hidden = false;

  const cardWidth = Math.min(320, window.innerWidth - 16);
  const left = THREE.MathUtils.clamp(clientX + 16, 8, Math.max(8, window.innerWidth - cardWidth - 8));
  const top = THREE.MathUtils.clamp(clientY + 16, 8, Math.max(8, window.innerHeight - 190));
  card.style.left = `${left}px`;
  card.style.top = `${top}px`;
}

function hideDesktopGalaxyInfo() {
  document.querySelector('#galaxyInfoCard').hidden = true;
}

function selectGalaxyFromController(controller) {
  controllerRotation.identity().extractRotation(controller.matrixWorld);
  galaxyPickOrigin.setFromMatrixPosition(controller.matrixWorld);
  galaxyPickDirection.set(0, 0, -1).applyMatrix4(controllerRotation).normalize();
  const index = pickGalaxyFromRay(galaxyPickOrigin, galaxyPickDirection);
  if (index >= 0) {
    state.selectedGalaxyIndex = index;
    vrGalaxyInfo.show(galaxies[index]);
  } else {
    state.selectedGalaxyIndex = null;
    vrGalaxyInfo.hide();
  }
}

const actions = {
  slower() {
    state.speed = Math.max(0, state.speed - 0.15);
    if (state.speed > 0) state.pausedAtT0 = false;
    updateHud();
  },
  faster() {
    state.speed = Math.min(2.5, state.speed + 0.15);
    if (state.speed > 0) state.pausedAtT0 = false;
    updateHud();
  },
  lessBeamOpacity() {
    state.beamOpacity = Math.max(0, state.beamOpacity - 0.005);
    lightRig.setBeamOpacity(state.beamOpacity);
    const slider = document.querySelector('#beamOpacity');
    if (slider) slider.value = String(state.beamOpacity);
    updateHud();
  },
  moreBeamOpacity() {
    state.beamOpacity = Math.min(0.40, state.beamOpacity + 0.005);
    lightRig.setBeamOpacity(state.beamOpacity);
    const slider = document.querySelector('#beamOpacity');
    if (slider) slider.value = String(state.beamOpacity);
    updateHud();
  },
  lessGasFraction() {
    state.gasFraction = Math.max(0, state.gasFraction - 0.05);
    lightRig.setGasFraction(state.gasFraction);
    const slider = document.querySelector('#gasFraction');
    if (slider) slider.value = String(state.gasFraction);
    updateHud();
  },
  moreGasFraction() {
    state.gasFraction = Math.min(1, state.gasFraction + 0.05);
    lightRig.setGasFraction(state.gasFraction);
    const slider = document.querySelector('#gasFraction');
    if (slider) slider.value = String(state.gasFraction);
    updateHud();
  },
  lessGasThickness() {
    state.gasThickness = Math.max(0, state.gasThickness - 0.10);
    lightRig.setGasThicknessScale(state.gasThickness);
    const slider = document.querySelector('#gasThickness');
    if (slider) slider.value = String(state.gasThickness);
    updateHud();
  },
  moreGasThickness() {
    state.gasThickness = Math.min(1.5, state.gasThickness + 0.10);
    lightRig.setGasThicknessScale(state.gasThickness);
    const slider = document.querySelector('#gasThickness');
    if (slider) slider.value = String(state.gasThickness);
    updateHud();
  },
  toggleBlobs() {
    state.blobsVisible = !state.blobsVisible;
    galaxyField.setBlobsVisible(state.blobsVisible);
    updateHud();
  },
  toggleBeams() { state.beamsVisible = !state.beamsVisible; lightRig.setBeamsVisible(state.beamsVisible); updateHud(); },
  toggleFixtures() { state.fixturesVisible = !state.fixturesVisible; lightRig.setFixturesVisible(state.fixturesVisible); updateHud(); },
  toggleLightDensity() {
    const dense = state.lightGridScale !== 1.5;
    state.lightGridScale = dense ? 1.5 : 1;
    // The 1.5×/axis grid has 2.25× as many beams. Keep the same half-opacity
    // benchmark used for the density test, and restore the normal default when returning.
    state.beamOpacity = dense ? DENSE_BEAM_OPACITY : NORMAL_BEAM_OPACITY;
    rebuildLightRig(state.lightGridScale);
    const opacitySlider = document.querySelector('#beamOpacity');
    if (opacitySlider) opacitySlider.value = String(state.beamOpacity);
    updateHud();
  },
  toggleSkyPlane() {
    state.skyPlaneFlattened = !state.skyPlaneFlattened;
    galaxyField.setSkyPlaneFlattened(state.skyPlaneFlattened, 0.5);
    updateHud();
  },
  resetOrStartRotation() {
    if (state.pausedAtT0) {
      state.speed = 1.0;
      state.pausedAtT0 = false;
    } else {
      galaxyTime = 0;
      state.speed = 0;
      state.pausedAtT0 = true;
      latestGalaxyPositions = galaxyField.update(0, 0);
      lightRig.update(latestGalaxyPositions, 0);
    }
    const speedSlider = document.querySelector('#speed');
    if (speedSlider) speedSlider.value = String(state.speed);
    updateHud();
  },
  async toggleSound() {
    state.soundEnabled = await audio.toggle();
    updateHud();
    vrPanel?.draw();
  },
  recenter() { applyViewPreset(); },
  selectGalaxyFromController(controller) {
    selectGalaxyFromController(controller);
  },
};

const vrPanel = new VRPanel({ renderer, camera, getState: () => state, actions });
vrPanel.attachControllersTo(playerRig);
const vrGalaxyInfo = new GalaxyInfoPanel({ camera });

const XR_MOVE_SPEED = 1.4; // metres per second at full stick deflection
const XR_STICK_DEADZONE = 0.16;
const xrMoveForward = new THREE.Vector3();
const xrMoveRight = new THREE.Vector3();
const xrMoveVector = new THREE.Vector3();
const xrPoseOrientation = new THREE.Quaternion();
const playerRigWorldQuaternion = new THREE.Quaternion();

function updateXRJoystickLocomotion(delta, frame) {
  if (!renderer.xr.isPresenting || !frame) return;

  const session = renderer.xr.getSession();
  if (!session) return;

  let source = null;
  for (const inputSource of session.inputSources) {
    if (inputSource.handedness === 'left' && inputSource.gamepad) {
      source = inputSource;
      break;
    }
  }
  if (!source) return;

  const axes = source.gamepad.axes ?? [];
  // xr-standard reserves axes[2]/axes[3] for the primary thumbstick.
  // Fall back to axes[0]/axes[1] only for non-standard/simple controllers.
  const rawX = axes.length >= 4 ? axes[2] : (axes.length >= 2 ? axes[0] : 0);
  const rawY = axes.length >= 4 ? axes[3] : (axes.length >= 2 ? axes[1] : 0);

  const stickMagnitude = Math.hypot(rawX, rawY);
  if (stickMagnitude <= XR_STICK_DEADZONE) return;
  const scaledMagnitude = Math.min(1, (stickMagnitude - XR_STICK_DEADZONE) / (1 - XR_STICK_DEADZONE));

  // Read the actual headset pose in local-floor coordinates rather than the
  // Three.js ArrayCamera. This makes movement follow exactly where the user
  // is looking, independent of view preset or eye-camera transforms.
  const referenceSpace = renderer.xr.getReferenceSpace();
  if (!referenceSpace) return;
  const pose = frame.getViewerPose(referenceSpace);
  if (!pose) return;

  const q = pose.transform.orientation;
  xrPoseOrientation.set(q.x, q.y, q.z, q.w);
  playerRig.getWorldQuaternion(playerRigWorldQuaternion);

  xrMoveForward.set(0, 0, -1)
    .applyQuaternion(xrPoseOrientation)
    .applyQuaternion(playerRigWorldQuaternion);
  xrMoveForward.y = 0;
  if (xrMoveForward.lengthSq() < 1e-8) return;
  xrMoveForward.normalize();

  // Horizontal right vector for the headset-facing frame.
  xrMoveRight.crossVectors(xrMoveForward, Y_UP).normalize();

  // WebXR thumbstick convention: x>0 is right; y<0 is forward.
  // Use the full stick vector so diagonal input produces diagonal movement.
  const stickX = rawX / stickMagnitude;
  const stickForward = -rawY / stickMagnitude;
  xrMoveVector.copy(xrMoveRight).multiplyScalar(stickX);
  xrMoveVector.addScaledVector(xrMoveForward, stickForward);
  if (xrMoveVector.lengthSq() > 1e-8) xrMoveVector.normalize();

  // Move only in x/z. The user's real local-floor headset height is untouched.
  playerRig.position.addScaledVector(xrMoveVector, scaledMagnitude * XR_MOVE_SPEED * delta);
}

let desktopHudHidden = true;

function setDesktopHudHidden(hidden) {
  desktopHudHidden = !!hidden;
  document.body.classList.toggle('hud-hidden', desktopHudHidden);
}

document.querySelector('#hideHud').addEventListener('click', () => setDesktopHudHidden(true));
document.querySelector('#showHud').addEventListener('click', () => setDesktopHudHidden(false));
setDesktopHudHidden(true);

renderer.xr.addEventListener('sessionstart', () => {
  document.querySelector('#hud').style.display = 'none';
  document.querySelector('#showHud').style.display = 'none';
  vrPanel.setVisible(true);

  // VR starts with diagnostic galaxy blobs hidden. The panel can turn them on
  // without changing the user's selected blob opacity.
  state.blobsVisible = false;
  galaxyField.setBlobsVisible(false);

  // Keep the universe fixed in room coordinates.  Start the viewer at the
  // same front-of-room overview used on desktop instead of forcing inhabit.
  desiredRoot.set(0, 0, 0);
  currentRoot.set(0, 0, 0);
  worldRoot.position.set(0, 0, 0);
  playerRig.position.set(0, lightRig.minY, 0);
  playerRig.rotation.set(0, 0, 0);
  queueXRViewPreset();
  vrPanel.draw();
});
renderer.xr.addEventListener('sessionend', () => {
  vrPanel.setVisible(false);
  vrGalaxyInfo.hide();
  document.querySelector('#hud').style.display = '';
  document.querySelector('#showHud').style.display = '';
  setDesktopHudHidden(desktopHudHidden);

  // Preserve the user's blob visibility choice when returning to desktop.
  galaxyField.setBlobsVisible(state.blobsVisible);
  xrPlacementPending = false;
  playerRig.position.set(0, 0, 0);
  playerRig.rotation.set(0, 0, 0);
  applyViewPreset();
});

document.querySelector('#speed').addEventListener('input', (event) => {
  state.speed = Number(event.target.value);
  state.pausedAtT0 = false;
  updateHud(); vrPanel.draw();
});
document.querySelector('#coherence').addEventListener('input', (event) => {
  state.coherence = Number(event.target.value);
  updateHud(); vrPanel.draw();
});
document.querySelector('#beamOpacity').addEventListener('input', (event) => {
  state.beamOpacity = Number(event.target.value);
  lightRig.setBeamOpacity(state.beamOpacity);
  updateHud(); vrPanel.draw();
});
document.querySelector('#gasFraction').addEventListener('input', (event) => {
  state.gasFraction = Number(event.target.value);
  lightRig.setGasFraction(state.gasFraction);
  updateHud(); vrPanel.draw();
});
document.querySelector('#gasThickness').addEventListener('input', (event) => {
  state.gasThickness = Number(event.target.value);
  lightRig.setGasThicknessScale(state.gasThickness);
  updateHud(); vrPanel.draw();
});
document.querySelector('#blobOpacity').addEventListener('input', (event) => {
  state.blobOpacity = Number(event.target.value);
  galaxyField.setBlobOpacity(state.blobOpacity);
  updateHud(); vrPanel.draw();
});
document.querySelector('#toggleBeams').addEventListener('click', () => { actions.toggleBeams(); vrPanel.draw(); });
document.querySelector('#toggleFixtures').addEventListener('click', () => { actions.toggleFixtures(); vrPanel.draw(); });
document.querySelector('#toggleBlobs').addEventListener('click', () => { actions.toggleBlobs(); vrPanel.draw(); });
document.querySelector('#toggleLightDensity').addEventListener('click', () => { actions.toggleLightDensity(); vrPanel.draw(); });
document.querySelector('#toggleSkyPlane').addEventListener('click', () => { actions.toggleSkyPlane(); vrPanel.draw(); });
document.querySelector('#resetGalaxiesT0').addEventListener('click', () => { actions.resetOrStartRotation(); vrPanel.draw(); });
document.querySelector('#recenterView').addEventListener('click', () => actions.recenter());
document.querySelector('#closeGalaxyInfo').addEventListener('click', hideDesktopGalaxyInfo);
canvas.addEventListener('pointerup', (event) => {
  if (renderer.xr.isPresenting) return;

  // v0.29: flat-screen galaxy picking is available only on a desktop-like
  // fine, hover-capable primary pointer. Some touch browsers synthesize
  // mouse-like pointer events after taps, so pointerType alone is not enough.
  const desktopPointer = window.matchMedia('(pointer: fine)').matches
    && window.matchMedia('(hover: hover)').matches;
  if (!desktopPointer || event.pointerType !== 'mouse') return;

  const rect = canvas.getBoundingClientRect();
  desktopPickNdc.set(
    ((event.clientX - rect.left) / rect.width) * 2 - 1,
    -((event.clientY - rect.top) / rect.height) * 2 + 1,
  );
  camera.updateMatrixWorld(true);
  desktopPickRaycaster.setFromCamera(desktopPickNdc, camera);
  const index = pickGalaxyFromRay(desktopPickRaycaster.ray.origin, desktopPickRaycaster.ray.direction);
  if (index >= 0) showDesktopGalaxyInfo(index, event.clientX, event.clientY);
  else hideDesktopGalaxyInfo();
});
window.addEventListener('keydown', (event) => {
  if (event.key.toLowerCase() === 'r' && !renderer.xr.isPresenting) actions.recenter();
});

document.querySelector('#toggleSound').addEventListener('click', () => {
  actions.toggleSound();
});

function updateWorldAnchor() {
  // v0.29 has only the outside/free-navigation mode. The astronomical room
  // remains fixed; desktop OrbitControls, physical XR walking, and joystick
  // locomotion move the viewer instead of moving the universe.
  worldRoot.position.set(0, 0, 0);
}

function resize() {
  const width = window.innerWidth;
  const height = window.innerHeight;
  renderer.setSize(width, height);
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
  mist.setPixelRatio(window.devicePixelRatio);
  camera.aspect = width / height;
  camera.updateProjectionMatrix();
}
window.addEventListener('resize', resize);

updateHud();
applyViewPreset();

renderer.setAnimationLoop((time, frame) => {
  const delta = Math.min(clock.getDelta(), 0.05);
  elapsed += delta;

  // Galaxy orbital time is tracked separately so the t=0 reset can be exact.
  // The 0.5 s sky-plane projection remains independent of display speed.
  galaxyTime += delta * state.speed;
  latestGalaxyPositions = galaxyField.update(galaxyTime, delta);

  updateWorldAnchor();
  applyPendingXRPlacement(frame);
  const viewCamera = renderer.xr.isPresenting ? renderer.xr.getCamera(camera) : camera;
  viewCamera.getWorldPosition(viewerWorldPosition);
  worldRoot.updateWorldMatrix(true, false);
  viewerLocalPosition.copy(viewerWorldPosition);
  worldRoot.worldToLocal(viewerLocalPosition);
  lightRig.update(latestGalaxyPositions, galaxyTime);

  mist.update({
    time: elapsed,
    speed: state.speed,
    coherence: state.coherence,
    brightness: state.mistBrightness,
  });

  updateXRJoystickLocomotion(delta, frame);
  vrPanel.update();
  if (!renderer.xr.isPresenting) controls.update();
  renderer.render(scene, camera);
});
