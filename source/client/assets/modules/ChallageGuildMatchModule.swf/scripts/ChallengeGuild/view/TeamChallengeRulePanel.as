package ChallengeGuild.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TeamChallengeRulePanel extends PopUpWindow
   {
      
      public static const NAME:String = "TeamChallengeRulePanel";
      
      public var HEIGHT:int = 376;
      
      public var WIDTH:int = 463;
      
      public function TeamChallengeRulePanel(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc11_:Label = null;
         var _loc12_:XML = null;
         super(this.WIDTH,this.HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("matchrule").bitmapData);
         var _loc5_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc5_.x = 8;
         _loc5_.y = 34;
         _loc5_.setSize(446,292);
         this.addChild(_loc5_);
         var _loc6_:ScrollPane = new ScrollPane(428,272);
         _loc6_.y = 42;
         _loc6_.x = 20;
         this.addChild(_loc6_);
         var _loc7_:XMLList = XmlManager.getXml("teamConquestContent").children();
         var _loc8_:String = "";
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_.length())
         {
            _loc11_ = new Label("",TextFormatLib.format_0xFFB932_12px);
            _loc11_.width = 410;
            _loc11_.multiline = true;
            _loc11_.wordWrap = true;
            _loc12_ = XmlManager.getXml("teamConquestContent").elements()[_loc9_];
            _loc8_ += StringUtil.substitute("<font color = \'#ffed89\' size=\'14\'>{0}</font><br/>",String(_loc12_.@title));
            _loc8_ = _loc8_ + (String(_loc12_.toString()) + "<br/>");
            _loc11_.htmlText = _loc8_;
            _loc11_.textColor = 16772489;
            _loc6_.addToPane(_loc11_);
            _loc9_++;
         }
         var _loc10_:Button = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc10_.x = this.WIDTH - _loc10_.width >> 1;
         _loc10_.y = this.HEIGHT - 40;
         this.addChild(_loc10_);
         _loc10_.addEventListener(MouseEvent.CLICK,this.onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return this.HEIGHT;
      }
   }
}

