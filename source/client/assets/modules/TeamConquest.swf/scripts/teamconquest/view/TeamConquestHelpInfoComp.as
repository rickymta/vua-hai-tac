package teamconquest.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class TeamConquestHelpInfoComp extends PopUpWindow
   {
      
      public static const NAME:String = "BloodHelpInfoComp";
      
      public function TeamConquestHelpInfoComp()
      {
         super();
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         isLive = false;
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc1_.x = 14;
         _loc1_.y = 32;
         var _loc2_:UISkin = addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc2_.x = 27;
         _loc2_.y = 46;
         _loc2_.setSize(400,2);
         var _loc3_:TextFormat = new TextFormat("Verdana",12,16759090);
         _loc3_.leading = 2;
         var _loc4_:Label = addChild(new Label(Globalization.getString("bloodwar.67"),_loc3_)) as Label;
         _loc4_.x = 27;
         _loc4_.y = 70;
         _loc4_.wordWrap = true;
         _loc4_.width = 400;
         _loc4_.mouseEnabled = _loc4_.mouseWheelEnabled = false;
         _loc1_.setSize(432,_loc4_.y + _loc4_.textHeight);
         var _loc5_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("btn_normal"))) as Button;
         _loc5_.x = 180;
         _loc5_.y = _loc1_.y + _loc1_.height + 5;
         setSize(454,_loc5_.y + _loc5_.height + 10);
         _loc5_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

