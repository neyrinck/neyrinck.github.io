# v0.29 validation

- `package.json` version is `0.29.0`.
- Visible desktop and VR labels say `v0.29`.
- Flat-screen galaxy picking requires all of: WebXR not presenting, `(pointer: fine)`, `(hover: hover)`, and `event.pointerType === "mouse"`.
- Coarse/no-hover phone and tablet touch interfaces therefore do not open galaxy information cards from canvas taps.
- VR right-trigger galaxy selection is unchanged.
- JavaScript syntax validated with `node --check`.
