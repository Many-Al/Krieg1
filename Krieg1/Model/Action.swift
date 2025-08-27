//
//  Action.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * يمثل إجراء يمكن تنفيذه بواسطة بطل أو خصم.
 * - damage == 0: يفعل تعويذة الحماية (تعويضة).
 * - damage > 0: يسبب ضررًا للخصم.
 * - damage < 0: يشفي البطل.
 */
struct Action {
    let name: String
    let damage: Int
}
