package collections.view.preview
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class PreviewPopup extends PopUpWindow
   {
      
      public static const NAME:String = "collections.PreviewPopup";
      
      private var titleText:Label;
      
      public var viewContainer:UISprite;
      
      public function PreviewPopup(w:int, h:int)
      {
         super(w,h);
         this.titleText = new Label("",TextFormatLib.yellow_14px);
         addChild(this.titleText);
         this.viewContainer = new UISprite();
         this.viewContainer.mouseEnabled = false;
         this.viewContainer.mouseChildren = false;
         this.viewContainer.x = 18;
         this.viewContainer.y = 37;
         addChild(this.viewContainer);
      }
      
      public function setData(id:int, claz:Class) : void
      {
         this.viewContainer.clearAllChild(this.viewContainer);
         this.viewContainer.addChild(new claz(id));
      }
      
      public function setTitle(text:String) : void
      {
         this.titleText.htmlText = text;
         this.titleText.x = (this.bg.width - this.titleText.width) / 2 >> 0;
         this.titleText.y = Number(2);
      }
   }
}

