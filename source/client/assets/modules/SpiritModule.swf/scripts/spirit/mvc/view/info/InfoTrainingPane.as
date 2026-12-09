package spirit.mvc.view.info
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.spirit.SpiritData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.Globalization;
   
   public class InfoTrainingPane extends UISprite
   {
      
      public var text_expTrain_cost:Label;
      
      public var text_expTrain_gain:Label;
      
      public var btn_expTrain:Button;
      
      public var btn_expTrain_oneKey:Button;
      
      public var text_expTrain_remain:Label;
      
      public var text_goldTrain_cost:Label;
      
      public var text_goldTrain_gain:Label;
      
      public var btn_goldTrain:Button;
      
      public var btn_goldTrain_oneKey:Button;
      
      public var text_goldTrain_remain:Label;
      
      public var radio_powder1:RadioButton;
      
      public var radio_powder2:RadioButton;
      
      public var radio_powder3:RadioButton;
      
      public var btn_powderTrain:Button;
      
      public var btn_powderTrain_oneKey:Button;
      
      public var btn_putCave:Button;
      
      public var btn_huntPreview:Button;
      
      public var text_hunt_countdown:Label;
      
      private var _selectedSpiritId:String = "";
      
      public function InfoTrainingPane()
      {
         super();
         this.createUISkin("line2",0,0,370,2);
         this.createUISkin("line2",0,56,370,2);
         this.createUISkin("line2",0,112,370,2);
         this.createSubtitle("title_bg_2",4,3,65,26,Globalization.getString("spirit.28"),TextFormatLib.format_0xFFB932_12px,8,6);
         this.text_expTrain_cost = this.createLabel("",TextFormatLib.format_0x00FF00_12px,77,4);
         this.text_expTrain_gain = this.createLabel("",TextFormatLib.format_0x00FF00_12px,221,4);
         this.btn_expTrain = this.createButton(Globalization.getString("spirit.29"),TextFormatLib.format_0xFFB932_12px,50,"btn_topMenu",104,35);
         this.btn_expTrain_oneKey = this.createButton(Globalization.getString("spirit.30"),TextFormatLib.format_0xFFB932_12px,62,"btn_topMenu",162,35);
         this.text_expTrain_remain = this.createLabel("",TextFormatLib.format_0xFFFFFF_12px,237,33);
         this.createSubtitle("title_bg_2",4,59,65,26,Globalization.getString("spirit.31"),TextFormatLib.format_0xFFB932_12px,8,62);
         this.text_goldTrain_cost = this.createLabel("",TextFormatLib.format_0x00FF00_12px,77,60);
         this.text_goldTrain_gain = this.createLabel("",TextFormatLib.format_0x00FF00_12px,221,60);
         this.btn_goldTrain = this.createButton(Globalization.getString("spirit.29"),TextFormatLib.format_0xFFB932_12px,50,"btn_topMenu",104,91);
         this.btn_goldTrain_oneKey = this.createButton(Globalization.getString("spirit.30"),TextFormatLib.format_0xFFB932_12px,62,"btn_topMenu",162,91);
         this.text_goldTrain_remain = this.createLabel("",TextFormatLib.format_0xFFFFFF_12px,237,89);
         this.createSubtitle("title_bg_2",4,115,65,26,Globalization.getString("spirit.32"),TextFormatLib.format_0xFFB932_12px,8,118);
         this.radio_powder1 = new RadioButton("",TextFormatLib.format_0x00FF00_12px);
         this.radio_powder1.x = 74;
         this.radio_powder1.y = 121;
         addChild(this.radio_powder1);
         this.radio_powder2 = new RadioButton("",TextFormatLib.format_0x00FF00_12px);
         this.radio_powder2.x = 74;
         this.radio_powder2.y = 148;
         addChild(this.radio_powder2);
         this.radio_powder3 = new RadioButton("",TextFormatLib.format_0x00FF00_12px);
         this.radio_powder3.x = 74;
         this.radio_powder3.y = 177;
         addChild(this.radio_powder3);
         this.radio_powder1.gpName = this.radio_powder2.gpName = this.radio_powder3.gpName = "spiritPowderTrain";
         this.btn_powderTrain = this.createButton(Globalization.getString("spirit.29"),TextFormatLib.format_0xFFB932_12px,50,"btn_topMenu",132,202);
         this.btn_powderTrain_oneKey = this.createButton(Globalization.getString("spirit.30"),TextFormatLib.format_0xFFB932_12px,62,"btn_topMenu",192,202);
         this.createLabel(Globalization.getString("spirit.33"),TextFormatLib.format_0xFFFFFF_12px_center,70,227,242,"center");
         this.btn_putCave = this.createButton(Globalization.getString("spirit.34"),TextFormatLib.format_0xFFB932_12px,78,"btn_topMenu",20,248);
         this.btn_huntPreview = this.createButton(Globalization.getString("spirit.35"),TextFormatLib.format_0xFFB932_12px,88,"btn_topMenu",270,248);
         this.text_hunt_countdown = this.createLabel("",TextFormatLib.format_0xFF0000_12px,112,248,148,"center");
      }
      
      private function createUISkin(param1:String, param2:Number, param3:Number, param4:Number = 0, param5:Number = 0) : UISkin
      {
         var _loc6_:UISkin = UIManager.getUISkin(param1);
         if(param4 > 0 && param5 > 0)
         {
            _loc6_.setSize(param4,param5);
         }
         _loc6_.x = param2;
         _loc6_.y = param3;
         this.addChild(_loc6_);
         return _loc6_;
      }
      
      private function createLabel(param1:String, param2:TextFormat, param3:Number, param4:Number, param5:int = 0, param6:String = "left") : Label
      {
         var _loc7_:Label = new Label(param1,param2,[FilterLib.glow_0x272727]);
         _loc7_.x = param3;
         _loc7_.y = param4;
         if(param5 > 0)
         {
            _loc7_.width = param5;
         }
         _loc7_.autoSize = param6;
         this.addChild(_loc7_);
         return _loc7_;
      }
      
      private function createButton(param1:String, param2:TextFormat, param3:Number, param4:String, param5:Number, param6:Number) : Button
      {
         var _loc7_:Button = new Button(param1,param2,param3,UIManager.getMultiUISkin(param4));
         _loc7_.setTextOffset(0,-2);
         _loc7_.x = param5;
         _loc7_.y = param6;
         this.addChild(_loc7_);
         return _loc7_;
      }
      
      private function createSubtitle(param1:String, param2:Number, param3:Number, param4:Number, param5:Number, param6:String, param7:TextFormat, param8:Number, param9:Number) : void
      {
         this.createUISkin(param1,param2,param3,param4,param5);
         this.createLabel(param6,param7,param8,param9);
      }
      
      public function setData(param1:SpiritData, param2:int, param3:int) : void
      {
         this._selectedSpiritId = param1.uid;
         this.text_expTrain_cost.htmlText = StringUtil.substitute(Globalization.getString("spirit.36"),param1.normal_grow);
         this.text_expTrain_gain.htmlText = StringUtil.substitute(Globalization.getString("spirit.37"),param1.normal_grow_exp);
         this.text_expTrain_remain.htmlText = StringUtil.substitute(Globalization.getString("spirit.38"),param2);
         this.text_goldTrain_cost.htmlText = StringUtil.substitute(Globalization.getString("spirit.39"),param1.gold_grow);
         this.text_goldTrain_gain.htmlText = StringUtil.substitute(Globalization.getString("spirit.37"),param1.gold_grow_exp);
         this.text_goldTrain_remain.htmlText = StringUtil.substitute(Globalization.getString("spirit.40"),param3);
         this.updatePowderTrainRadio(this.radio_powder1,param1,0);
         this.updatePowderTrainRadio(this.radio_powder2,param1,1);
         this.updatePowderTrainRadio(this.radio_powder3,param1,2);
         var _loc4_:RadioButton = this.getDefaultRadio();
         _loc4_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         this.setHuntCountdown(param1);
      }
      
      private function getDefaultRadio() : RadioButton
      {
         if(this.radio_powder1.isCheck)
         {
            return this.radio_powder1;
         }
         if(this.radio_powder2.isCheck)
         {
            return this.radio_powder2;
         }
         if(this.radio_powder3.isCheck)
         {
            return this.radio_powder3;
         }
         return this.radio_powder1;
      }
      
      private function updatePowderTrainRadio(param1:RadioButton, param2:SpiritData, param3:int) : void
      {
         var _loc4_:String = param2.item_grow[param3];
         var _loc5_:Array = _loc4_.split("|");
         var _loc6_:String = _loc5_[0];
         var _loc7_:int = int(_loc5_[1]);
         var _loc8_:IBasicInterface = ItemManager.getInstance().getItemTemplate(_loc6_);
         var _loc9_:String = _loc8_.name;
         var _loc10_:int = int(MainData.getInstance().bagData.userBag.numItems(int(_loc6_)));
         var _loc11_:String = this.getHasNumString(_loc10_,_loc7_);
         var _loc12_:String = StringUtil.substitute(Globalization.getString("spirit.41"),_loc9_,_loc11_,_loc7_,param2.item_grow_exp[param3]);
         param1.setRadioText(_loc12_,true);
         param1.name = _loc4_ + "|" + param2.item_grow_exp[param3];
      }
      
      private function getHasNumString(param1:int, param2:int) : String
      {
         var _loc3_:String = param1 < param2 ? "ff0000" : "00ff00";
         return "<font color=\'#" + _loc3_ + "\'>" + param1 + "</font>";
      }
      
      public function setHuntCountdown(param1:SpiritData) : void
      {
         if(param1.canReward)
         {
            this.text_hunt_countdown.textColor = ColorLib.red;
            this.text_hunt_countdown.text = Globalization.getString("spirit.42");
            Facade.getInstance().sendNotification(NoticeConst.SPIRIT_HUNT_REWARD);
         }
         else if(param1.start_countdown <= 0)
         {
            this.text_hunt_countdown.textColor = ColorLib.color_00FF00;
            this.text_hunt_countdown.text = Globalization.getString("spirit.43");
         }
         else
         {
            this.text_hunt_countdown.textColor = ColorLib.red;
            this.text_hunt_countdown.text = Globalization.getString("spirit.44") + CountTimer.formatTime(param1.start_countdown,CountTimer.showType_hour_minutes_seconds);
         }
      }
   }
}

