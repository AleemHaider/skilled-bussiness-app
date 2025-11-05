import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/responsive.dart';

class PrivacyAndTerms extends StatelessWidget {
  const PrivacyAndTerms({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leadingWidth: Responsive.isTablet(context) ? 120 : 56,
        leading: Padding(
          padding: EdgeInsets.only(left: Responsive.isTablet(context) ? 12 : 0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: CircleAvatar(
                backgroundColor: backButtonColor,
                child: Center(
                  child: Icon(
                    Icons.keyboard_arrow_left,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ),
          ),
        ),
        title: Text(
          "Help & Support",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          height: Get.height,
          width: Get.width,
          margin: EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: Stack(
            children: [
              ListView(
                children: [
                  SizedBox(
                    height: Get.height * 0.025,
                  ),
                  Text(
                    'Privacy & Terms',
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Last update 28 Mar, 2022',
                    style: GoogleFonts.manrope(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: Get.height * 0.02,
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xffFBC799),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text(
                        'Privacy policy',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 15),
                  textWiget(
                      text:
                          'Skilld built the Skilld app as a Free app. This SERVICE is provided by Skilld at no cost and is intended for use as is.'),
                  textWiget(
                      text:
                          'This page is used to inform visitors regarding our policies with the collection, use, and disclosure of Personal Information if anyone decided to use our Service.'),
                  textWiget(
                      text:
                          'If you choose to use our Service, then you agree to the collection and use of information in relation to this policy. The Personal Information that we collect is used for providing and improving the Service. We will not use or share your information with anyone except as described in this Privacy Policy.'),
                  textWiget(
                      text:
                          'The terms used in this Privacy Policy have the same meanings as in our Terms and Conditions, which are accessible at Skilld unless otherwise defined in this Privacy Policy.'),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    'Information Collection and Use',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  textWiget(
                      text:
                          'For a better experience, while using our Service, we may require you to provide us with certain personally identifiable information, including but not limited to date of birth. This is so that we can give you a personalised experience and show you age related content and the information that we request will be retained by us and used as described in this privacy policy. The app does use third-party services that may collect information used to identify you.'),
                  textWiget(
                      text:
                          ' Link to the privacy policy of third-party service providers used by the app'),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    'ADD THIRD PARTY INFORMATION HERE ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      // color: Colors.grey.shade500,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'ADD DESCRIPTION OF ALL THIRD PARTY INFORMATION ',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  textWiget(text: 'Cookies'),
                  textWiget(
                      text:
                          'Cookies are files with a small amount of data that are commonly used as anonymous unique identifiers. These are sent to your browser from the websites that you visit and are stored on your device\'s internal memory.'),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'ADD INFORMATION ON WHAT COOKIES THE AP USES ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      // color: Colors.grey.shade500,
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  textWiget(text: 'Service Providers'),
                  textWiget(
                      text:
                          ' We may employ third-party companies and individuals due to the following\nreasons:\nTo facilitate our Service;\nTo provide the Service on our behalf;\nTo perform Service-related services;\nor To assist us in analyzing how our Service is used.\nWe want to inform users of this Service that these third parties have access to their Personal Information.The reason is to perform the tasks assigned to them on our behalf. However, they are obligated not to disclose or use the information for any other purpose.'),
                  SizedBox(
                    height: 23,
                  ),
                  textWiget(
                      text:
                          'Security\nWe value your trust in providing us your Personal Information, thus we are striving to use commercially acceptable means of protecting it. But remember that no method of transmission over the internet, or method of electronic storage is 100% secure and reliable, and we cannot guarantee its absolute security.\n\nLinks to Other Sites\nThis Service may contain links to other sites. If you click on a third-party link, you will be directed to that site. Note that these external sites are not operated by us. Therefore, we strongly advise you to review the Privacy Policy of these websites. We have no control over and assume no responsibility for the content, privacy policies, or practices of any third-party sites or services.\n\nChildren’s Privacy\nThese Services are available to any age, and if you see any content you perceive to be inappropriate for any age group, please do not hesitate to contact us through the contact us section of this app.\n\nChanges to This Privacy Policy\nWe may update our Privacy Policy from time to time. Thus, you are advised to review this page periodically for any changes. We will notify you of any changes by posting the new Privacy Policy on this page.\nThis policy is effective as of LAUNCH DATE '),
                  SizedBox(
                    height: 25,
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xffFBC799),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text(
                        'Terms & Conditions',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 15),
                  textWiget(
                    text:
                        'By downloading or using the app, these terms will automatically apply to you – you should make sure therefore that you read them carefully before using the app. You’re not allowed to copy or modify the app, any part of the app, or our trademarks in any way. You’re not allowed to attempt to extract the source code of the app, and you also shouldn’t try to translate the app into other languages or make derivative versions. The app itself, and all the trademarks, copyright, database rights, and other intellectual property rights related to it, still belong to Skilld.',
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  textWiget(
                    text:
                        'Skilld is committed to ensuring that the app is as useful and efficient as possible. For that reason, we reserve the right to make changes to the app or to charge for its services, at any time and for any reason. We will never charge you for the app or its services without making it very clear to you exactly what you’re paying for.',
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  textWiget(
                    text:
                        'The Skilld app stores and processes personal data that you have provided to us, to provide our Service. It’s your responsibility to keep your phone and access to the app secure. We therefore recommend that you do not jailbreak or root your phone, which is the process of removing software restrictions and limitations imposed by the official operating system of your device. It could make your phone vulnerable to malware/viruses/malicious programs, compromise your phone’s security features and it could mean that the Skilld app won’t work properly or at all.',
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  textWiget(
                    text:
                        'The app does use third-party services that declare their Terms and Conditions.',
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  textWiget(
                    text:
                        'Link to Terms and Conditions of third-party service providers used by the app',
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'ADD ANY TERMS AND CONDITIONS RELATED TO THIRD PARTY SERVICES OR OTHER',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  textWiget(
                    text: 'Changes to This Terms and Conditions',
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  textWiget(
                    text:
                        'We may update our Terms and Conditions from time to time. Thus, you are advised to review this page periodically for any changes. We will notify you of any changes by posting the new Terms and Conditions on this page.',
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      textWiget(
                          text:
                              'These terms and conditions are effective as of '),
                      Container(
                        margin: EdgeInsets.only(bottom: 2),
                        child: Text(
                          ' LAUNCH DATE',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Get.height * 0.06,
                  ),
                  textWiget(text: 'End of Page'),
                  const SizedBox(
                    height: 80,
                  ),
                ],
              ),
              Positioned(
                bottom: Get.height * 0.015,
                left: 0,
                right: 0,
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 60,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xffFBC799),
                    ),
                    child: Text(
                      'I UNDERSTAND',
                      style: GoogleFonts.manrope(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget textWiget({String? text}) {
    return Text(
      text!,
      style: GoogleFonts.manrope(
        height: 2.5,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: Colors.grey.shade500,
      ),
    );
  }
}
