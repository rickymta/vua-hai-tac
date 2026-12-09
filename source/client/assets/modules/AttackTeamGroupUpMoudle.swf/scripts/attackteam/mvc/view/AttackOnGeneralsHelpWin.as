package attackteam.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AttackOnGeneralsHelpWin extends PopUpWindow
   {
      
      public static const NAME:String = "AttackOnGeneralsHelpWin";
      
      public function AttackOnGeneralsHelpWin()
      {
         super(466,372);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("helpTitle").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 20;
         _loc1_.y = 40;
         _loc1_.setSize(420,290);
         addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(436,272);
         _loc2_.y = 48;
         this.addChild(_loc2_);
         var _loc3_:UISprite = new UISprite();
         _loc3_.x = -8;
         _loc2_.addToPane(_loc3_);
         var _loc4_:Label = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         _loc4_.x = 36;
         _loc4_.width = 390;
         _loc4_.wordWrap = true;
         _loc4_.mouseEnabled = false;
         _loc4_.multiline = true;
         var _loc5_:XMLList = XmlManager.getXml("boatBattle_help").children();
         var _loc6_:String = _loc5_.toString();
         _loc4_.htmlText = _loc6_;
         _loc3_.addChild(_loc4_);
         var _loc7_:Button = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc7_.x = 185;
         _loc7_.y = 335;
         addChild(_loc7_);
         _loc7_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

