package challenge.mvc.view
{
   import challenge.xmlParser.ChallengeXMLManager;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeNoticeWin extends PopUpWindow
   {
      
      public static const NAME:String = "challenge.mvc.view.ChallengeNoticeWin";
      
      public function ChallengeNoticeWin()
      {
         var _loc3_:Label = null;
         var _loc4_:TextFormat = null;
         super(473,418);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(448,368);
         _loc1_.x = 8;
         _loc1_.y = 26;
         addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(450,356);
         _loc2_.y = 32;
         _loc2_.alwaysHideScrollBar = false;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 430;
         _loc1_.x = 18;
         _loc1_.y = 28;
         _loc2_.addToPane(_loc1_);
         _loc3_ = new Label(Globalization.getString("challenge.2"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 8;
         _loc3_.y = 4;
         _loc3_.width = 444;
         _loc2_.addToPane(_loc3_);
         _loc4_ = TextFormatLib.format_0xFFED89_12px;
         _loc4_.leading = 8;
         _loc3_ = this.createLabel("",_loc4_,30,38,444,_loc2_);
         _loc4_.leading = 0;
         var _loc5_:String = StringUtil.substitute(Globalization.getString("challenge.3"),ChallengeXMLManager.instance.getJoinCostBellyByLV(1));
         _loc5_ = _loc5_ + Globalization.getString("challenge.4");
         _loc5_ = _loc5_ + Globalization.getString("challenge.5");
         _loc5_ = _loc5_ + Globalization.getString("challenge.6");
         _loc5_ = _loc5_ + Globalization.getString("challenge.22");
         _loc5_ = _loc5_ + Globalization.getString("challenge.23");
         _loc5_ = _loc5_ + Globalization.getString("challenge.24");
         _loc3_.htmlText = _loc5_;
         var _loc6_:Number = _loc3_.y + _loc3_.textHeight + 10;
         var _loc7_:Label = this.createLabel(Globalization.getString("challenge.7"),TextFormatLib.format_0x00FF00_14px,8,_loc6_,444,_loc2_,"center");
         _loc6_ = _loc7_.y + _loc7_.textHeight + 10;
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 430;
         _loc1_.x = 18;
         _loc1_.y = _loc6_;
         _loc2_.addToPane(_loc1_);
         _loc6_ += 10;
         _loc4_ = TextFormatLib.format_0xFFED89_12px;
         _loc4_.leading = 8;
         var _loc8_:Label = this.createLabel("",_loc4_,30,_loc6_,444,_loc2_);
         _loc4_.leading = 0;
         var _loc9_:String = "";
         _loc9_ = _loc9_ + (Globalization.getString("challenge.8") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(1)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.9") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(2)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.10") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(4)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.11") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(8)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.12") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(16)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.13") + ChallengeXMLManager.instance.getPrizeInfoByState(this.getStateIndex(32)));
         _loc9_ = _loc9_ + (Globalization.getString("challenge.29") + ChallengeXMLManager.instance.getCheerPrizeInfo());
         _loc8_.htmlText = _loc9_;
         _loc6_ = _loc8_.y + _loc8_.textHeight + 10;
         var _loc10_:Label = this.createLabel(Globalization.getString("challenge.30"),TextFormatLib.format_0x00FF00_14px,8,_loc6_,400,_loc2_,"center");
         _loc6_ = _loc10_.y + _loc10_.textHeight + 10;
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 430;
         _loc1_.x = 18;
         _loc1_.y = _loc6_;
         _loc2_.addToPane(_loc1_);
         _loc6_ += 10;
         this.createLabel(Globalization.getString("challenge.31"),TextFormatLib.format_0xFFB932_12px,30,_loc6_,54,_loc2_);
         this.createLabel(Globalization.getString("challenge.32"),TextFormatLib.format_0xFFB932_12px,216,_loc6_,54,_loc2_);
         _loc4_ = TextFormatLib.format_0xFFED89_12px;
         _loc4_.leading = 8;
         var _loc11_:Label = this.createLabel("",_loc4_,102,_loc6_,140,_loc2_);
         _loc11_.htmlText = ChallengeXMLManager.instance.getCheerLuckyPrizeInfo();
         var _loc12_:Label = this.createLabel("",_loc4_,294,_loc6_,140,_loc2_);
         _loc12_.htmlText = ChallengeXMLManager.instance.getFinalLuckyPrizeInfo();
         _loc4_.leading = 0;
         _loc6_ = _loc11_.y + _loc11_.textHeight + 10;
         var _loc13_:Array = ChallengeXMLManager.instance.getLuckyPrizeItem(1);
         (_loc13_) && this.createItem(_loc13_,_loc11_.x,_loc6_,_loc2_);
         var _loc14_:Array = ChallengeXMLManager.instance.getLuckyPrizeItem(2);
         (_loc14_) && this.createItem(_loc14_,_loc12_.x,_loc6_,_loc2_);
      }
      
      private function createItem(param1:Array, param2:Number, param3:Number, param4:ScrollPane) : void
      {
         var _loc7_:SlotTemplete = null;
         var _loc8_:Array = null;
         var _loc9_:Slot = null;
         var _loc5_:int = int(param1.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new SlotTemplete();
            _loc8_ = String(param1[_loc6_]).split("|");
            _loc7_.tempID = _loc8_[0];
            _loc7_.num = _loc8_[1];
            _loc9_ = new Slot();
            _loc9_.x = param2;
            _loc9_.y = param3;
            _loc9_.setItem(_loc7_,false,false,false,false);
            param4.addToPane(_loc9_);
            param2 += _loc9_.width + 5;
            _loc6_++;
         }
      }
      
      private function createLabel(param1:String, param2:TextFormat, param3:Number, param4:Number, param5:Number, param6:ScrollPane, param7:* = "left") : Label
      {
         var _loc8_:Label = new Label(param1,param2,[FilterLib.glow_0x272727]);
         _loc8_.autoSize = param7;
         _loc8_.x = param3;
         _loc8_.y = param4;
         _loc8_.width = 444;
         _loc8_.mouseWheelEnabled = false;
         param6.addToPane(_loc8_);
         return _loc8_;
      }
      
      private function getStateIndex(param1:int) : int
      {
         switch(param1)
         {
            case 32:
               return 0;
            case 16:
               return 1;
            case 8:
               return 2;
            case 4:
               return 3;
            case 2:
               return 4;
            case 1:
               return 5;
            default:
               throw new Error("不存在该状态");
         }
      }
      
      override public function get posHeight() : Number
      {
         return 418;
      }
   }
}

