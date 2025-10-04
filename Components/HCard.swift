//
//  HCard.swift
//  Animated
//
//  Created by Admin on 01.10.25.
//

import SwiftUI

struct HCard: View {
    var sections: CourseSection
    var body: some View {
        HStack(spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text(sections.title)
                    .customFont(.title2)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(sections.caption)
                    .customFont(.body)
            }
            Divider()
            sections.image
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: 110)
        .background(sections.color)
        .foregroundStyle(.white)
        .mask(RoundedRectangle(cornerRadius: 30, style: .continuous))
    }
}

#Preview {
    HCard(sections: courseSections[0])
}
