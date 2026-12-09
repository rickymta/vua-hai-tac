package teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import teamchallengeentermodule.utils.GL;
   import teamchallengeentermodule.utils.Texture;
   
   public class HelpInfoComp extends PopUpWindow
   {
      
      public static const NAME:String = "teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.HelpInfoComp";
      
      public function HelpInfoComp()
      {
         super();
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_PROMPT).bitmapData,-10);
         isLive = false;
         var _loc1_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc1_.x = 14;
         _loc1_.y = 32;
         var _loc2_:Label = addChild(new Label(GL.HELP_TITLE_1,TextFormatLib.format_0x00FF00_12px_center)) as Label;
         _loc2_.x = 27;
         _loc2_.y = 46;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.width = 400;
         var _loc3_:Label = addChild(new Label(GL.HELP_INFO_1,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 27;
         _loc3_.y = _loc2_.y + _loc2_.textHeight + 6;
         _loc3_.wordWrap = true;
         _loc3_.width = 400;
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_2)) as UISkin;
         _loc4_.x = 27;
         _loc4_.y = _loc3_.y + _loc3_.textHeight + 10;
         _loc4_.setSize(400,2);
         var _loc5_:Label = addChild(new Label(GL.HELP_TITLE_2,TextFormatLib.format_0x00FF00_12px_center)) as Label;
         _loc5_.x = 27;
         _loc5_.y = _loc4_.y + 12;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc5_.width = 400;
         var _loc6_:Label = addChild(new Label(GL.HELP_INFO_2,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc6_.x = 27;
         _loc6_.y = _loc5_.y + _loc5_.textHeight + 6;
         _loc6_.wordWrap = true;
         _loc6_.width = 400;
         _loc1_.setSize(432,_loc6_.y + _loc6_.textHeight);
         var _loc7_:Button = addChild(new Button(GL.CONFIRM,null,80,UIManager.getMultiUISkin(Texture.BTN_NORMAL))) as Button;
         _loc7_.x = 180;
         _loc7_.y = _loc1_.y + _loc1_.height + 5;
         setSize(454,_loc7_.y + _loc7_.height + 10);
         _loc7_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

