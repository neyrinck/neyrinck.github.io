/* -----------------------------------------------
/* How to use? : Check the GitHub README
/* ----------------------------------------------- */

/* To load a config file (particles.json) you need to host this demo (MAMP/WAMP/local)... */
/*
particlesJS.load('particles-js', 'particles.json', function() {
  console.log('particles.js loaded - callback');
});
*/

/* Otherwise just put the config content (json): */

particlesJS('particles-js',
  
  {
    "particles": {
      "number": {
        "value": 80,
        "density": {
          "enable": true,
          "value_area": 800
        }
      },
      "color": {
        "value": "#ddd"
      },
      "shape": {
        "type": "circle",
        "stroke": {
          "width": 0,
          "color": "#888888"
        },
        "polygon": {
          "nb_sides": 5
        },
        "image": {
          "src": "img/github.svg",
          "width": 100,
          "height": 100
        }
      },
      "opacity": {
        "value": 0.5,
        "random": false,
        "anim": {
          "enable": false,
          "speed": 1,
          "opacity_min": 0.1,
          "sync": false
        }
      },
      "size": {
        "value": 5,
        "random": true,
        "anim": {
          "enable": false,
          "speed": 40,
          "size_min": 0.1,
          "sync": false
        }
      },
      "line_linked": {
        "enable": true,
        "distance": 150,
        "color": "#777",
        "opacity": 0.4,
        "width": 1
      },
      "move": {
        "enable": true,
        "speed": 6,
        "direction": "none",
        "random": false,
        "straight": false,
        "out_mode": "out",
        "attract": {
          "enable": false,
          "rotateX": 600,
          "rotateY": 1200
        }
      }
    },
    "interactivity": {
      "detect_on": "canvas",
      "events": {
        "onhover": {
          "enable": false,
          "mode": "repulse"
        },
        "onclick": {
          "enable": true,
          "mode": "push"
        },
        "resize": true
      },
      "modes": {
        "grab": {
          "distance": 400,
          "line_linked": {
            "opacity": 1
          }
        },
        "bubble": {
          "distance": 400,
          "size": 40,
          "duration": 2,
          "opacity": 8,
          "speed": 3
        },
        "repulse": {
          "distance": 200
        },
        "push": {
          "particles_nb": 4
        },
        "remove": {
          "particles_nb": 2
        }
      }
    },
    "retina_detect": true,
    "config_demo": {
      "hide_card": false,
      "background_color": "#b61924",
      "background_image": "",
      "background_position": "50% 50%",
      "background_repeat": "no-repeat",
      "background_size": "cover"
    }
  }

);

/* -------------------------------------------------------------
   Mouse attraction
-------------------------------------------------------------- */
(function addMouseAttraction() {
  var ATTRACTION_RADIUS = 200;
  var ATTRACTION_STRENGTH = 0.025;
  var MAX_PARTICLE_SPEED = 1.5;

  function tryToStart() {
    var container = document.getElementById('particles-js');
    var canvas = container && container.querySelector('canvas.particles-js-canvas-el');

    if (!canvas || !window.pJSDom || !window.pJSDom.length) {
      requestAnimationFrame(tryToStart);
      return;
    }

    var pjsEntry = null;

    for (var i = 0; i < window.pJSDom.length; i++) {
      if (
        window.pJSDom[i].pJS &&
        window.pJSDom[i].pJS.canvas &&
        window.pJSDom[i].pJS.canvas.el === canvas
      ) {
        pjsEntry = window.pJSDom[i];
        break;
      }
    }

    if (!pjsEntry) {
      requestAnimationFrame(tryToStart);
      return;
    }

    var mouse = {
      x: 0,
      y: 0,
      active: false
    };

    var radius2 = ATTRACTION_RADIUS * ATTRACTION_RADIUS;

    function setMousePosition(event) {
      var rect = canvas.getBoundingClientRect();

      mouse.x =
        (event.clientX - rect.left) *
        canvas.width / rect.width;

      mouse.y =
        (event.clientY - rect.top) *
        canvas.height / rect.height;

      mouse.active = true;
    }

    canvas.addEventListener('pointerenter', setMousePosition);
    canvas.addEventListener('pointermove', setMousePosition);

    canvas.addEventListener('pointerleave', function () {
      mouse.active = false;
    });

    function attractParticles() {
      if (mouse.active) {
        var particles = pjsEntry.pJS.particles.array;

        for (var j = 0; j < particles.length; j++) {
          var p = particles[j];

          var dx = mouse.x - p.x;
          var dy = mouse.y - p.y;

          var d2 = dx * dx + dy * dy;

          if (d2 > 0 && d2 < radius2) {
            var d = Math.sqrt(d2);

            var force =
              ATTRACTION_STRENGTH *
              (1 - d / ATTRACTION_RADIUS);

            p.vx += force * dx / d;
            p.vy += force * dy / d;

            var speed = Math.sqrt(
              p.vx * p.vx +
              p.vy * p.vy
            );

            if (speed > MAX_PARTICLE_SPEED) {
              p.vx *= MAX_PARTICLE_SPEED / speed;
              p.vy *= MAX_PARTICLE_SPEED / speed;
            }
          }
        }
      }

      requestAnimationFrame(attractParticles);
    }

    requestAnimationFrame(attractParticles);
  }

  requestAnimationFrame(tryToStart);
})();