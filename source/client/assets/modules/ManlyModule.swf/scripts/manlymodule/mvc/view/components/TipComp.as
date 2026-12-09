package manlymodule.mvc.view.components
{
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
         var _loc2_:UISkin = addChild(UIManager.getUISkin("info_bg")) as UISkin;
         var _loc3_:Label = addChild(new Label(param1,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 10;
         _loc3_.y = 10;
         _loc3_.width = 165;
         _loc3_.wordWrap = true;
         _loc2_.setSize(180,_loc3_.y + _loc3_.textHeight + 20);
      }
   }
}

