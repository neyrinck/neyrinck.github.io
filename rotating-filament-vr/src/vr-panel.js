import * as THREE from 'three';

export class VRPanel {
  constructor({ renderer, camera, getState, actions }) {
    this.renderer = renderer;
    this.camera = camera;
    this.getState = getState;
    this.actions = actions;
    this.visible = false;
    this.buttonRegions = [];
    this.leftButtonLatch = [false, false];

    this.canvas = document.createElement('canvas');
    this.canvas.width = 768;
    this.canvas.height = 512;
    this.ctx = this.canvas.getContext('2d');
    this.texture = new THREE.CanvasTexture(this.canvas);
    this.texture.colorSpace = THREE.SRGBColorSpace;

    const geometry = new THREE.PlaneGeometry(0.72, 0.48);
    const material = new THREE.MeshBasicMaterial({
      map: this.texture,
      transparent: true,
      opacity: 0.96,
      side: THREE.DoubleSide,
      depthTest: false,
    });
    this.mesh = new THREE.Mesh(geometry, material);
    this.mesh.renderOrder = 10000;
    this.mesh.position.set(0, -0.08, -0.85);
    this.mesh.visible = this.visible;
    camera.add(this.mesh);

    this.controllers = [renderer.xr.getController(0), renderer.xr.getController(1)];
    this.controllers.forEach((controller) => {
      controller.userData.inputSource = null;
      controller.addEventListener('connected', (event) => {
        controller.userData.inputSource = event.data;
        if (event.data.handedness === 'right') this.addRay(controller);
      });
      controller.addEventListener('disconnected', () => {
        controller.userData.inputSource = null;
      });
      controller.addEventListener('selectstart', () => {
        const source = controller.userData.inputSource;
        if (source?.handedness !== 'right') return;
        const panelConsumed = this.activateFromController(controller);
        if (!panelConsumed && this.actions.selectGalaxyFromController) {
          this.actions.selectGalaxyFromController(controller);
        }
      });
    });

    this.raycaster = new THREE.Raycaster();
    this.rotationMatrix = new THREE.Matrix4();
    this.draw();
  }

  attachControllersTo(parent) {
    this.controllers.forEach((controller) => {
      if (controller.parent !== parent) parent.add(controller);
    });
  }

  addRay(controller) {
    if (controller.getObjectByName('panelRay')) return;
    const geometry = new THREE.BufferGeometry().setFromPoints([
      new THREE.Vector3(0, 0, 0),
      new THREE.Vector3(0, 0, -1),
    ]);
    const material = new THREE.LineBasicMaterial({ color: 0xbfd0ff, transparent: true, opacity: 0.72 });
    const ray = new THREE.Line(geometry, material);
    ray.name = 'panelRay';
    ray.scale.z = 2.5;
    controller.add(ray);
  }

  setVisible(visible) {
    this.visible = visible;
    this.mesh.visible = visible;
  }

  toggleVisible() {
    this.setVisible(!this.visible);
  }

  drawButton(x, y, w, h, label, action, active = false) {
    const ctx = this.ctx;
    ctx.fillStyle = active ? 'rgba(168,195,255,0.28)' : 'rgba(88,112,175,0.15)';
    ctx.strokeStyle = active ? 'rgba(220,233,255,0.65)' : 'rgba(190,210,255,0.28)';
    ctx.lineWidth = 2;
    ctx.beginPath();
    ctx.roundRect(x, y, w, h, 12);
    ctx.fill();
    ctx.stroke();
    ctx.fillStyle = 'rgba(244,248,255,0.94)';
    ctx.font = '500 20px system-ui, sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(label, x + w / 2, y + h / 2);
    this.buttonRegions.push({ x, y, w, h, action });
  }

  draw() {
    const state = this.getState();
    const ctx = this.ctx;
    this.buttonRegions = [];
    ctx.clearRect(0, 0, this.canvas.width, this.canvas.height);
    ctx.fillStyle = 'rgba(4,8,22,0.90)';
    ctx.fillRect(0, 0, this.canvas.width, this.canvas.height);

    ctx.fillStyle = 'rgba(245,248,255,0.96)';
    ctx.font = '700 26px system-ui, sans-serif';
    ctx.textAlign = 'left';
    ctx.fillText('ROTATING FILAMENT', 42, 48);
    ctx.fillStyle = 'rgba(200,214,255,0.62)';
    ctx.font = '17px system-ui, sans-serif';
    ctx.fillText('OUTSIDE VIEW · v0.29', 42, 80);

    // Row 1: visibility / sound.
    this.drawButton(42, 112, 154, 58, state.beamsVisible ? 'beams: on' : 'beams: off', 'toggleBeams', state.beamsVisible);
    this.drawButton(207, 112, 154, 58, state.blobsVisible ? 'blobs: on' : 'blobs: off', 'toggleBlobs', state.blobsVisible);
    this.drawButton(372, 112, 154, 58, state.fixturesVisible ? 'lights: on' : 'lights: off', 'toggleFixtures', state.fixturesVisible);
    this.drawButton(537, 112, 186, 58, state.soundEnabled ? 'wind: on' : 'wind: off', 'toggleSound', state.soundEnabled);

    // Row 2: time + recenter.
    this.drawButton(42, 195, 125, 58, 'slower', 'slower');
    this.drawButton(179, 195, 125, 58, 'faster', 'faster');
    this.drawButton(
      316, 195, 260, 58,
      state.pausedAtT0 ? 'start rotation' : 'reset galaxies t=0',
      'resetOrStartRotation',
      state.pausedAtT0,
    );
    this.drawButton(588, 195, 135, 58, 'recenter', 'recenter');

    // Row 3: beam opacity + gas-beam budget.
    this.drawButton(42, 278, 150, 58, 'beam α −', 'lessBeamOpacity');
    this.drawButton(205, 278, 150, 58, 'beam α +', 'moreBeamOpacity');
    this.drawButton(368, 278, 167, 58, 'gas beams −', 'lessGasFraction');
    this.drawButton(548, 278, 175, 58, 'gas beams +', 'moreGasFraction');

    // Row 4: gas thickness + dense-light benchmark + sky projection.
    this.drawButton(42, 356, 130, 54, 'thickness −', 'lessGasThickness');
    this.drawButton(184, 356, 130, 54, 'thickness +', 'moreGasThickness');
    this.drawButton(326, 356, 185, 54, state.lightGridScale === 1.5 ? 'lights: 1.5×/axis' : 'lights: 1×/axis', 'toggleLightDensity', state.lightGridScale === 1.5);
    this.drawButton(523, 356, 200, 54, state.skyPlaneFlattened ? 'restore 3D' : 'sky plane x=0', 'toggleSkyPlane', state.skyPlaneFlattened);

    ctx.fillStyle = 'rgba(215,226,255,0.65)';
    ctx.font = '15px system-ui, sans-serif';
    ctx.textAlign = 'left';
    ctx.fillText(
      `time ${state.speed.toFixed(2)}×   α ${state.beamOpacity.toFixed(3)}   gas ${Math.round(state.gasFraction * 100)}%   thick ${state.gasThickness.toFixed(2)}×   grid ${state.lightGridScale}×/axis`,
      42,
      440,
    );
    ctx.fillStyle = 'rgba(190,205,245,0.46)';
    ctx.font = '13px system-ui, sans-serif';
    ctx.textAlign = 'center';
    const footerX = this.canvas.width / 2;
    ctx.fillText('Right trigger selects controls or a nearby galaxy. Left stick moves/strafe.', footerX, 468);
    ctx.fillText('Left X or Y toggles panel. Earth = −x; sky plane = yz.', footerX, 493);

    this.texture.needsUpdate = true;
  }

  activateFromController(controller) {
    if (!this.visible) return false;
    this.rotationMatrix.identity().extractRotation(controller.matrixWorld);
    this.raycaster.ray.origin.setFromMatrixPosition(controller.matrixWorld);
    this.raycaster.ray.direction.set(0, 0, -1).applyMatrix4(this.rotationMatrix).normalize();
    const hit = this.raycaster.intersectObject(this.mesh, false)[0];
    if (!hit?.uv) return false;

    // If the ray hits the panel at all, consume the trigger so it cannot also
    // select a galaxy behind the panel.
    const x = hit.uv.x * this.canvas.width;
    const y = (1 - hit.uv.y) * this.canvas.height;
    const region = this.buttonRegions.find((b) => x >= b.x && x <= b.x + b.w && y >= b.y && y <= b.y + b.h);
    if (region && this.actions[region.action]) {
      this.actions[region.action]();
      this.draw();
    }
    return true;
  }

  update() {
    if (!this.renderer.xr.isPresenting) return;

    // Quest Touch's standard gamepad mapping normally exposes X/Y at indices 4/5.
    // We use either button as a visibility toggle and edge-detect to avoid repeats.
    for (const controller of this.controllers) {
      const source = controller.userData.inputSource;
      if (source?.handedness !== 'left' || !source.gamepad) continue;
      const xPressed = !!source.gamepad.buttons[4]?.pressed;
      const yPressed = !!source.gamepad.buttons[5]?.pressed;
      const now = [xPressed, yPressed];
      if ((now[0] && !this.leftButtonLatch[0]) || (now[1] && !this.leftButtonLatch[1])) {
        this.toggleVisible();
      }
      this.leftButtonLatch = now;
    }
  }
}
