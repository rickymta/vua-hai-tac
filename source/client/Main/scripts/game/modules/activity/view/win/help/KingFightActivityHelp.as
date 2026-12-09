package game.modules.activity.view.win.help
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
   
   public class KingFightActivityHelp extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.activity.view.win.help.KingPeakActivityHelp";
      
      private var _width:Number = 463;
      
      private var _height:Number = 376;
      
      private var _confrimBtn:Button;
      
      private const XML_NAME:String = "kingPeak_content";
      
      public function KingFightActivityHelp()
      {
         var _loc5_:XML = null;
         var _loc6_:Button = null;
         var _loc7_:Label = null;
         var _loc8_:Label = null;
         var _loc9_:String = null;
         super(this._width,this._height);
         setTitleImageData(AssetManager.getImgData("peakFight_ruleTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.y = 34;
         _loc1_.setSize(446,292);
         this.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(428,272);
         _loc2_.y = 42;
         _loc2_.x = 20;
         this.addChild(_loc2_);
         var _loc3_:XMLList = XmlManager.getXml("peak_fight_content").elements();
         var _loc4_:Number = 0;
         for each(_loc5_ in _loc3_)
         {
            _loc7_ = new Label("",TextFormatLib.format_0xFFB932_14px_center);
            _loc7_.width = 410;
            _loc7_.multiline = true;
            _loc7_.wordWrap = true;
            _loc8_ = new Label("",TextFormatLib.format_0xFFB932_12px);
            _loc8_.width = 410;
            _loc8_.multiline = true;
            _loc8_.wordWrap = true;
            _loc9_ = "<font color = \'#ffed89\' size=\'14\' align=\'center\'>" + String(_loc5_.@title) + "</font><br/>";
            _loc7_.htmlText = _loc9_;
            _loc2_.addToPane(_loc7_);
            _loc7_.textColor = 16772489;
            _loc7_.y = _loc4_;
            _loc9_ = String(_loc5_.toString());
            _loc8_.htmlText = _loc9_;
            _loc8_.textColor = 16772489;
            _loc8_.y = _loc7_.y + _loc7_.height;
            _loc2_.addToPane(_loc8_);
            _loc4_ = _loc8_.y + _loc8_.height;
         }
         _loc6_ = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc6_.x = this._width - _loc6_.width >> 1;
         _loc6_.y = this._height - 40;
         this.addChild(_loc6_);
         _loc6_.addEventListener(MouseEvent.CLICK,this.onClick);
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

