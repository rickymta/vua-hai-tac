package roulettewheelmodule.mvc.view.components
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TipComp extends UISprite
   {
      
      public function TipComp(param1:String, param2:String)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc3_:Number = 140;
         var _loc4_:UISkin = addChild(UIManager.getUISkin("info_bg")) as UISkin;
         _loc4_.width = 160;
         var _loc5_:UISprite = addChild(new UISprite()) as UISprite;
         _loc5_.x = _loc5_.y = 10;
         _loc5_.addChild(new Label(param1,TextFormatLib.format_0xFFB932_12px));
         var _loc6_:UISkin = _loc5_.addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc6_.setSize(_loc3_,2);
         _loc6_.y = 20;
         var _loc7_:Label = _loc5_.addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc7_.x = 0;
         _loc7_.y = 24;
         _loc7_.wordWrap = true;
         _loc7_.width = _loc3_ + 4;
         _loc7_.htmlText = param2;
         _loc4_.height = _loc7_.y + _loc7_.textHeight + 30;
      }
   }
}

