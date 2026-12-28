// JavaScript must be written in ECMAScript 5.1.

var MOVE_SPEED = 2000
var WHEEL_SPEED = 32

// Number keys 1-4 jump to the center of each screen quadrant
// Karabiner coordinates start at the top-left corner and y increases downward
var QUADRANTS = [
  { key: '1', x: '25%', y: '25%' }, // top-left
  { key: '2', x: '75%', y: '25%' }, // top-right
  { key: '3', x: '25%', y: '75%' }, // bottom-left
  { key: '4', x: '75%', y: '75%' }, // bottom-right
]

function main() {
  var manipulators = [
    moveCursor('1', 0),
    moveCursor('2', 1),
    moveCursor('3', 2),
    {
      type: 'basic',
      from: { key_code: 'f18', modifiers: { optional: ['any'] } },
      to: [{ set_variable: { name: 'mouse_mode', value: 1 } }],
      to_after_key_up: [{ set_variable: { name: 'mouse_mode', value: 0 } }],
    },
  ]

  for (var i = 0; i < QUADRANTS.length; i++) {
    manipulators.push(moveToQuadrant(QUADRANTS[i]))
  }

  manipulators.push(
    inMouseMode('w', { mouse_key: { y: -MOVE_SPEED } }),
    inMouseMode('a', { mouse_key: { x: -MOVE_SPEED } }),
    inMouseMode('s', { mouse_key: { y: MOVE_SPEED } }),
    inMouseMode('d', { mouse_key: { x: MOVE_SPEED } }),
    inMouseMode('r', { mouse_key: { vertical_wheel: -WHEEL_SPEED } }),
    inMouseMode('f', { mouse_key: { vertical_wheel: WHEEL_SPEED } }),
    inMouseMode('hyphen', { pointing_button: 'button1' }),
    inMouseMode('equal_sign', { pointing_button: 'button2' })
  )

  return {
    description: 'Move cursor to monitor with left_control+1/2/3, mouse mode while holding f18',
    description_notes: [
      '- left_control+1/2/3: center of monitor 1/2/3 (with 1px nudge for HocusFocus)',
      '- f18 + 1/2: center of top-left / top-right area on the current monitor',
      '- f18 + 3/4: center of bottom-left / bottom-right area on the current monitor',
      '- f18 + w/a/s/d: move cursor',
      '- f18 + r/f: wheel up/down',
      '- f18 + -/=: left/right click',
    ],
    manipulators: manipulators,
  }
}

// Move the cursor, then nudge it so HocusFocus picks up the window
function cursorTo(x, y, screen) {
  var pos = { x: x, y: y }
  if (screen !== undefined) {
    pos.screen = screen
  }
  return [
    { software_function: { set_mouse_cursor_position: pos } },
    { mouse_key: { x: 32 }, hold_down_milliseconds: 50 },
  ]
}

function moveCursor(from, screen) {
  return {
    type: 'basic',
    from: {
      key_code: from,
      modifiers: { mandatory: ['left_control'] },
    },
    to: cursorTo('50%', '50%', screen),
  }
}

// Without a screen, the position is relative to the monitor the cursor is on
function moveToQuadrant(q) {
  return {
    type: 'basic',
    from: { key_code: q.key, modifiers: { optional: ['any'] } },
    to: cursorTo(q.x, q.y),
    conditions: [{ type: 'variable_if', name: 'mouse_mode', value: 1 }],
  }
}

function inMouseMode(from, to) {
  return {
    type: 'basic',
    from: { key_code: from, modifiers: { optional: ['any'] } },
    to: [to],
    conditions: [{ type: 'variable_if', name: 'mouse_mode', value: 1 }],
  }
}

main()