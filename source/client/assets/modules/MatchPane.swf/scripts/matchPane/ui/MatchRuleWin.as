package matchPane.ui
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MatchRuleWin extends PopUpWindow
   {
      
      private var _width:Number = 463;
      
      private var _height:Number = 376;
      
      public function MatchRuleWin(param1:int = 100, param2:int = 100)
      {
         var _loc6_:XML = null;
         var _loc7_:String = null;
         super(this._width,this._height);
         setTitleImageData(AssetManager.getImgData("matchrule"));
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.x = 8;
         _loc3_.y = 34;
         _loc3_.setSize(446,292);
         this.addChild(_loc3_);
         var _loc4_:ScrollPane = new ScrollPane(428,272);
         _loc4_.y = 42;
         _loc4_.x = 20;
         this.addChild(_loc4_);
         var _loc5_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         _loc5_.width = 410;
         _loc5_.multiline = true;
         _loc5_.wordWrap = true;
         _loc6_ = XmlManager.getXml("conquestContent").elements()[0];
         _loc7_ = "<font color = \'#ffed89\' size=\'14\'>" + String(_loc6_.@title) + "</font><br/>";
         _loc7_ = _loc7_ + String(_loc6_.toString());
         _loc5_.htmlText = _loc7_;
         _loc5_.textColor = 16772489;
         _loc4_.addToPane(_loc5_);
         var _loc8_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         _loc8_.width = 410;
         _loc8_.multiline = true;
         _loc8_.wordWrap = true;
         _loc6_ = XmlManager.getXml("conquestContent").elements()[1];
         _loc7_ = "<font color = \'#ffed89\' size=\'14\'>" + String(_loc6_.@title) + "</font><br/>";
         _loc7_ = _loc7_ + String(_loc6_.toString());
         _loc8_.htmlText = _loc7_;
         _loc8_.y = _loc5_.y + _loc5_.height;
         _loc8_.textColor = 16772489;
         _loc4_.addToPane(_loc8_);
         var _loc9_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         _loc9_.width = 410;
         _loc9_.multiline = true;
         _loc9_.wordWrap = true;
         _loc6_ = XmlManager.getXml("conquestContent").elements()[2];
         _loc7_ = "<font color = \'#ffed89\' size=\'14\'>" + String(_loc6_.@title) + "</font><br/>";
         _loc7_ = _loc7_ + String(_loc6_.toString());
         _loc9_.htmlText = _loc7_;
         _loc9_.y = _loc8_.y + _loc8_.height;
         _loc9_.textColor = 16772489;
         _loc4_.addToPane(_loc9_);
         var _loc10_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         _loc10_.width = 410;
         _loc10_.multiline = true;
         _loc10_.wordWrap = true;
         _loc6_ = XmlManager.getXml("conquestContent").elements()[3];
         _loc7_ = "<font color = \'#ffed89\' size=\'14\'>" + String(_loc6_.@title) + "</font><br/>";
         _loc7_ = _loc7_ + String(_loc6_.toString());
         _loc10_.htmlText = _loc7_;
         _loc10_.y = _loc9_.y + _loc9_.height;
         _loc10_.textColor = 16772489;
         _loc4_.addToPane(_loc10_);
         var _loc11_:Button = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc11_.x = this._width - _loc11_.width >> 1;
         _loc11_.y = this._height - 40;
         this.addChild(_loc11_);
         _loc11_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return this._height;
      }
   }
}

