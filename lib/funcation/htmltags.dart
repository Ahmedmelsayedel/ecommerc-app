import 'dart:html' as html;

 updateMetaTags(String title, String description) {
  // تحديث العنوان
  html.document.title = title;

  // البحث عن وسم meta description وتعديله
  var metaDescription = html.document.querySelector("meta[name='description']");
  if (metaDescription != null) {
    metaDescription.setAttribute("content", description);
  } else {
    // في حال لم يكن موجودًا، نقوم بإضافته
    var meta = html.MetaElement();
    meta.name = "description";
    meta.content = description;
    html.document.head!.append(meta);
  }
}
