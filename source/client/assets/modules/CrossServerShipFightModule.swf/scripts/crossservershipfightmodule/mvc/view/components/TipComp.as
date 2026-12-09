package crossservershipfightmodule.mvc.view.components
{
   import crossservershipfightmodule.mvc.view.utils.Texture;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TipComp extends UISprite
   {
      
      public function TipComp(param1:String)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.INFO_BG)) as UISkin;
         _loc2_.setSize(100,80);
         var _loc3_:Label = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 10;
         _loc3_.y = 10;
         _loc3_.width = 90;
         _loc3_.wordWrap = true;
         _loc3_.htmlText = param1;
      }
   }
}

