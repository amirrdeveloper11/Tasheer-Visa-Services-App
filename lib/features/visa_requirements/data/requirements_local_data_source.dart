import '../../../core/domain/localized_text.dart';
import '../domain/requirement_set.dart';
import 'requirement_sources.dart';

/// Evidence-based requirement sets from the 2026-11-06 snapshot.
/// No exhaustive document checklist is invented for any category.
class RequirementsLocalDataSource {
  const RequirementsLocalDataSource();

  static const _pub = EvidenceLevel.officiallyPublished;
  static const _field = EvidenceLevel.formFieldOnly;

  static const _arabicNote = LocalizedText(
    'Data is entered in Arabic, except names of non-Arab visitors, which must '
        'match their passports',
    'تُدخل البيانات بالعربية، باستثناء أسماء الزائرين من غير العرب التي يجب '
        'أن تطابق جوازات سفرهم',
  );

  static const _mofaTarget = LocalizedText(
    'MOFA lists a 3-business-day service target for this MOFA request only '
        '(subject to extra procedures). It is not the full visa processing time '
        'or a Tasheer center commitment.',
    'تذكر وزارة الخارجية مدة مستهدفة للخدمة هي 3 أيام عمل لهذا الطلب فقط '
        '(مع احتمال إجراءات إضافية). وهي ليست مدة المعالجة الكاملة للتأشيرة ولا '
        'التزاماً من مركز تأشير.',
  );

  List<RequirementSet> sets() => const [
        RequirementSet(
          id: 'family_visit',
          title: LocalizedText(
              'Family Visit (MOFA)', 'الزيارة العائلية (وزارة الخارجية)'),
          summary: LocalizedText(
            'Sponsor/requester conditions published by MOFA.',
            'شروط الكفيل/مقدم الطلب المنشورة من وزارة الخارجية.',
          ),
          source: RequirementSources.mofaFamilyVisit,
          items: [
            RequirementItem(
              id: 'fv_form',
              evidence: _pub,
              text: LocalizedText(
                'Complete the electronic form on the MOFA electronic visa services platform',
                'تعبئة النموذج الإلكتروني عبر منصة الخدمات الإلكترونية للتأشيرات في وزارة الخارجية',
              ),
            ),
            RequirementItem(
              id: 'fv_auth',
              evidence: _pub,
              text: LocalizedText(
                'Electronic authentication by the Chamber of Commerce or the employer',
                'التوثيق الإلكتروني من الغرفة التجارية أو جهة العمل',
              ),
            ),
            RequirementItem(id: 'fv_arabic', evidence: _pub, text: _arabicNote),
            RequirementItem(
              id: 'fv_iqama',
              evidence: _pub,
              text: LocalizedText(
                'Resident requester: a valid Iqama',
                'إذا كان مقدم الطلب مقيماً: إقامة سارية',
              ),
            ),
            RequirementItem(
              id: 'fv_relative',
              evidence: _pub,
              text: LocalizedText(
                'The visitor must be a first-degree relative (parents, spouse, children)',
                'يجب أن يكون الزائر قريباً من الدرجة الأولى (الوالدان، الزوج/الزوجة، الأبناء)',
              ),
            ),
            RequirementItem(
              id: 'fv_work_iqama',
              evidence: _pub,
              text: LocalizedText(
                'A resident requester must hold a work Iqama, not a companion/dependent Iqama',
                'يجب أن تكون إقامة المقيم إقامة عمل وليست إقامة مرافق',
              ),
            ),
          ],
          warnings: [
            LocalizedText(
              'This is a sponsor/requester rule set, not a complete applicant document checklist.',
              'هذه شروط خاصة بالكفيل/مقدم الطلب، وليست قائمة كاملة بمستندات المتقدم.',
            ),
            _mofaTarget,
          ],
        ),
        RequirementSet(
          id: 'personal_visit',
          title: LocalizedText(
              'Personal Visit (MOFA)', 'الزيارة الشخصية (وزارة الخارجية)'),
          summary: LocalizedText(
            'A MOFA service for a visitor with no family or commercial relationship to the Saudi requester. Not the same as KSA Visa\'s Family and Friends category.',
            'خدمة من وزارة الخارجية لزائر لا تربطه بالمُقدِّم علاقة عائلية أو تجارية. وهي ليست نفس فئة العائلة والأصدقاء في منصة التأشيرات.',
          ),
          source: RequirementSources.mofaPersonalVisit,
          items: [
            RequirementItem(
              id: 'pv_requester',
              evidence: _pub,
              text: LocalizedText(
                'The listed beneficiary/requester is a Saudi citizen',
                'المستفيد/مقدم الطلب المذكور هو مواطن سعودي',
              ),
            ),
            RequirementItem(
              id: 'pv_relation',
              evidence: _pub,
              text: LocalizedText(
                'The visitor has no family or commercial relationship to the requester',
                'لا تربط الزائر بمقدم الطلب علاقة عائلية أو تجارية',
              ),
            ),
            RequirementItem(
              id: 'pv_form',
              evidence: _pub,
              text: LocalizedText(
                'Complete the electronic MOFA form',
                'تعبئة النموذج الإلكتروني الخاص بوزارة الخارجية',
              ),
            ),
            RequirementItem(id: 'pv_arabic', evidence: _pub, text: _arabicNote),
          ],
          warnings: [
            LocalizedText(
              'Do not apply these rules to other visa categories.',
              'لا تطبّق هذه الشروط على فئات التأشيرات الأخرى.',
            ),
            _mofaTarget,
          ],
        ),
        RequirementSet(
          id: 'tourism',
          title: LocalizedText(
              'Tourism (KSA Visa)', 'السياحة (منصة التأشيرات السعودية)'),
          summary: LocalizedText(
            'Eligibility routes and activity guidance shown on the national portal.',
            'مسارات الأهلية وإرشادات الأنشطة المعروضة في البوابة الوطنية.',
          ),
          source: RequirementSources.ksaTourism,
          items: [
            RequirementItem(
              id: 'to_route_countries',
              evidence: _pub,
              text: LocalizedText(
                'eVisa route: citizens of eligible countries',
                'مسار التأشيرة الإلكترونية: مواطنو الدول المؤهلة',
              ),
            ),
            RequirementItem(
              id: 'to_route_visas',
              evidence: _pub,
              text: LocalizedText(
                'eVisa route: holders of visit visas for Schengen, the USA or the UK',
                'مسار التأشيرة الإلكترونية: حاملو تأشيرات زيارة شنغن أو أمريكا أو بريطانيا',
              ),
            ),
            RequirementItem(
              id: 'to_route_residents',
              evidence: _pub,
              text: LocalizedText(
                'eVisa route: permanent residents of the USA, EU or UK',
                'مسار التأشيرة الإلكترونية: المقيمون إقامة دائمة في أمريكا أو الاتحاد الأوروبي أو بريطانيا',
              ),
            ),
            RequirementItem(
              id: 'to_route_gcc',
              evidence: _pub,
              text: LocalizedText(
                'eVisa route: residents of GCC countries',
                'مسار التأشيرة الإلكترونية: المقيمون في دول مجلس التعاون الخليجي',
              ),
            ),
            RequirementItem(
              id: 'to_activities',
              evidence: _pub,
              text: LocalizedText(
                'Listed activities: events/tourism, visiting family/friends and Umrah. Hajj is not permitted on a tourist visa',
                'الأنشطة المذكورة: الفعاليات/السياحة وزيارة الأهل والأصدقاء والعمرة. الحج غير مسموح بتأشيرة السياحة',
              ),
            ),
            RequirementItem(
              id: 'to_validity',
              evidence: _pub,
              text: LocalizedText(
                'Portal reference values: single entry 90 days validity / 90 days stay; multiple entry 1 year validity / 90 days stay',
                'قيم مرجعية من البوابة: الدخول لمرة واحدة صلاحية 90 يوماً / إقامة 90 يوماً؛ الدخول المتعدد صلاحية سنة / إقامة 90 يوماً',
              ),
            ),
          ],
          warnings: [
            LocalizedText(
              'Verify nationality eligibility and application route. These pages do not show that a Syrian passport qualifies for the eVisa.',
              'تحقق من أهلية الجنسية ومسار التقديم. هذه الصفحات لا تُظهر أن الجواز السوري مؤهل للتأشيرة الإلكترونية.',
            ),
            LocalizedText(
              'Validity and stay values are portal reference values, not a guarantee for a specific applicant or issued visa.',
              'قيم الصلاحية والإقامة قيم مرجعية من البوابة، وليست ضماناً لمتقدم محدد أو لتأشيرة صادرة.',
            ),
          ],
        ),
        RequirementSet(
          id: 'business_visit',
          title: LocalizedText('Business Visit (KSA Visa)',
              'زيارة الأعمال (منصة التأشيرات السعودية)'),
          summary: LocalizedText(
            'Visit for business meetings, conferences or partnerships.',
            'زيارة لحضور اجتماعات أو مؤتمرات أو شراكات تجارية.',
          ),
          source: RequirementSources.ksaBusiness,
          items: [
            RequirementItem(
              id: 'bv_purpose',
              evidence: _pub,
              text: LocalizedText(
                'Purpose: business-related meetings, conferences or partnerships',
                'الغرض: اجتماعات أو مؤتمرات أو شراكات تجارية',
              ),
            ),
            RequirementItem(
              id: 'bv_processing',
              evidence: _pub,
              text: LocalizedText(
                'The portal states processing typically takes 1–2 business days after the invitation letter (if applicable) and the visa request are submitted',
                'تذكر البوابة أن المعالجة تستغرق عادةً من يوم إلى يومي عمل بعد تقديم خطاب الدعوة (إن وجد) وطلب التأشيرة',
              ),
            ),
          ],
          warnings: [
            LocalizedText(
              'This is not a permanent employment visa and is not permission to work under an employment contract.',
              'هذه ليست تأشيرة عمل دائم، ولا تتيح العمل بموجب عقد عمل.',
            ),
            LocalizedText(
              'The processing statement comes from the national portal, not from the Damascus center.',
              'بيان مدة المعالجة صادر عن البوابة الوطنية وليس عن مركز دمشق.',
            ),
          ],
        ),
        RequirementSet(
          id: 'umrah_hajj',
          title: LocalizedText('Umrah and Hajj', 'العمرة والحج'),
          summary: LocalizedText(
            'How the national portal positions these two categories.',
            'كيف تعرض البوابة الوطنية هاتين الفئتين.',
          ),
          source: RequirementSources.ksaOptions,
          items: [
            RequirementItem(
              id: 'uh_umrah',
              evidence: _pub,
              text: LocalizedText(
                'Umrah is listed under Visit; the portal points applicants to Nusuk for Umrah applications',
                'العمرة مدرجة ضمن الزيارة، وتوجّه البوابة المتقدمين إلى منصة نسك لطلبات العمرة',
              ),
            ),
            RequirementItem(
              id: 'uh_hajj',
              evidence: _pub,
              text: LocalizedText(
                'Hajj is a distinct category limited to the Hajj season',
                'الحج فئة مستقلة ومقتصرة على موسم الحج',
              ),
            ),
          ],
          warnings: [
            LocalizedText(
              'SANA reported a separate "Saudi Visa Bio" app for pilgrims\' biometric registration. This prototype does not register biometrics.',
              'ذكرت سانا وجود تطبيق منفصل باسم "Saudi Visa Bio" لتسجيل البيانات الحيوية للحجاج والمعتمرين. هذا النموذج التجريبي لا يسجّل بيانات حيوية.',
            ),
          ],
        ),
        RequirementSet(
          id: 'form_fields',
          title: LocalizedText(
              'Common application form fields', 'حقول نماذج الطلب الشائعة'),
          summary: LocalizedText(
            'Information official forms ask you to enter. These are fields to fill in, not automatically documents to upload.',
            'معلومات تطلب النماذج الرسمية إدخالها. هي حقول للتعبئة وليست بالضرورة مستندات للرفع.',
          ),
          source: RequirementSources.applicationForms,
          items: [
            RequirementItem(
              id: 'ff_identity',
              evidence: _field,
              text: LocalizedText('Identity and name (Arabic/English)',
                  'الهوية والاسم (بالعربية/الإنجليزية)'),
            ),
            RequirementItem(
              id: 'ff_nationality_birth',
              evidence: _field,
              text: LocalizedText(
                  'Nationality and birth data', 'الجنسية وبيانات الميلاد'),
            ),
            RequirementItem(
              id: 'ff_contact',
              evidence: _field,
              text: LocalizedText('Contact information', 'معلومات التواصل'),
            ),
            RequirementItem(
              id: 'ff_occupation',
              evidence: _field,
              text: LocalizedText(
                  'Occupation, where requested', 'المهنة، عند طلبها'),
            ),
            RequirementItem(
              id: 'ff_passport',
              evidence: _field,
              text: LocalizedText(
                'Passport number, type, issue date, expiry date and place of issue',
                'رقم الجواز ونوعه وتاريخ الإصدار وتاريخ الانتهاء ومكان الإصدار',
              ),
            ),
            RequirementItem(
              id: 'ff_sponsor',
              evidence: _field,
              text: LocalizedText(
                'Relationship or sponsor details, where relevant',
                'بيانات القرابة أو الكفيل، عند الاقتضاء',
              ),
            ),
          ],
          warnings: [
            LocalizedText(
              'Complete requirements depend on visa type, nationality, sponsor situation and consular instructions. Confirm with the official channel.',
              'تعتمد المتطلبات الكاملة على نوع التأشيرة والجنسية ووضع الكفيل وتعليمات القنصلية. تأكد عبر القناة الرسمية.',
            ),
          ],
        ),
      ];
}
