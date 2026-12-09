package user.view
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.Environment;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UserRewardInfoPane extends UISprite
   {
      
      public static const RECEIVE_PEY:String = "receivePay";
      
      public var txt_name:Label;
      
      public var txt_value:Label;
      
      public var txt_lv:Label;
      
      public var txt_belly:Label;
      
      public var txt_reward:Label;
      
      public var txt_prize:Label;
      
      public var btn_pay:Button;
      
      public var rewardIcon:Icon;
      
      private var belly:int;
      
      private var lbl_prize:Label;
      
      public function UserRewardInfoPane()
      {
         var _loc1_:UISkin = null;
         var _loc2_:Sprite = null;
         super();
         _loc1_ = UIManager.getUISkin("group_bg");
         _loc1_.y = 8;
         addChild(_loc1_);
         _loc1_.setSize(225,396);
         _loc1_ = UIManager.getUISkin("reward_bg");
         _loc1_.x = 33;
         _loc1_.y = 12;
         addChild(_loc1_);
         this.rewardIcon = new Icon();
         this.rewardIcon.x = 44;
         this.rewardIcon.y = 46;
         addChild(this.rewardIcon);
         _loc2_ = this.createSp(Globalization.getString("user.21"));
         _loc2_.x = 4;
         _loc2_.y = 221;
         addChild(_loc2_);
         _loc2_ = this.createSp(Globalization.getString("user.22"));
         _loc2_.x = 4;
         _loc2_.y = 254;
         addChild(_loc2_);
         _loc2_ = this.createSp(Globalization.getString("user.23"));
         _loc2_.x = 4;
         _loc2_.y = 287;
         addChild(_loc2_);
         _loc2_ = this.createSp(Globalization.getString("user.24"));
         _loc2_.x = 4;
         _loc2_.y = 319;
         addChild(_loc2_);
         this.txt_value = this.createLabel("",TextFormatLib.format_Verdana_0x000000_12px,[],64,180,109,TextFieldAutoSize.CENTER);
         this.txt_name = new Label("",TextFormatLib.format_0x000000_14px,[FilterLib.glow_0xBEA884]);
         this.txt_name.autoSize = "center";
         this.txt_name.defaultTextFormat.bold = true;
         this.txt_name.x = 50;
         this.txt_name.y = 157;
         this.txt_name.width = 122;
         addChild(this.txt_name);
         _loc1_ = UIManager.getUISkin("star");
         _loc1_.y = 224;
         _loc1_.x = 130;
         addChild(_loc1_);
         this.txt_lv = this.createLabel("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],80,227,50,TextFieldAutoSize.RIGHT);
         this.txt_belly = this.createLabel("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],60,258,154,TextFieldAutoSize.CENTER);
         this.txt_reward = this.createLabel("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],60,291,154,TextFieldAutoSize.CENTER);
         this.lbl_prize = this.createLabel(Globalization.getString("user.27"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],67,324);
         this.txt_prize = this.createLabel("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],145,324,76,TextFieldAutoSize.CENTER);
         this.btn_pay = new Button(Globalization.getString("user.28"),TextFormatLib.format_0xFFB932_12px,87);
         this.btn_pay.x = 70;
         this.btn_pay.y = 358;
         this.btn_pay.enabled = false;
         addChild(this.btn_pay);
      }
      
      public function canRecievePay(param1:Boolean) : void
      {
         if(param1)
         {
            this.btn_pay.buttonMode = true;
            this.btn_pay.enabled = true;
            this.btn_pay.addEventListener(MouseEvent.CLICK,this.receivePay_Handler);
         }
         else
         {
            this.btn_pay.buttonMode = false;
            this.btn_pay.enabled = false;
            this.btn_pay.removeEventListener(MouseEvent.CLICK,this.receivePay_Handler);
         }
      }
      
      private function receivePay_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RECEIVE_PEY,false,false,this.belly.toString()));
      }
      
      private function createSp(param1:String) : Sprite
      {
         var _loc2_:UISkin = null;
         var _loc3_:Sprite = new Sprite();
         _loc2_ = UIManager.getUISkin("text_bg");
         _loc2_.setSize(217,27);
         _loc3_.addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("title_bg_2");
         _loc2_.y = 1;
         _loc2_.setSize(61,26);
         _loc3_.addChild(_loc2_);
         var _loc4_:Label = new Label(param1,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 1;
         _loc4_.y = 4;
         _loc3_.addChild(_loc4_);
         return _loc3_;
      }
      
      private function createLabel(param1:String, param2:TextFormat, param3:Array, param4:int, param5:int, param6:int = 0, param7:String = "left") : Label
      {
         var _loc8_:Label = new Label(param1,param2,param3);
         _loc8_.autoSize = param7;
         _loc8_.x = param4;
         _loc8_.y = param5;
         param6 && (_loc8_.width = param6);
         addChild(_loc8_);
         return _loc8_;
      }
      
      public function setData(param1:UserData, param2:int) : void
      {
         var rewardXML:XML = null;
         var lv:int = 0;
         var curXML:XMLList = null;
         var nextXML:XMLList = null;
         var value:String = null;
         var len:int = 0;
         var i:int = 0;
         var str:String = null;
         var userDt:UserData = param1;
         var achieve:int = param2;
         var getRewardLv:Function = function(param1:int):int
         {
            var needReward:int = 0;
            var achieve:int = param1;
            var level:int = 1;
            var len:int = rewardXML.children().length();
            while(true)
            {
               needReward = int(rewardXML.children().(@level == level).@nextLv_need);
               if(achieve <= needReward)
               {
                  break;
               }
               if(level >= len)
               {
                  level = len;
                  break;
               }
               level++;
            }
            return level;
         };
         rewardXML = XmlManager.getXml("salary");
         lv = getRewardLv(achieve * Environment.USER_REWARD_BASE);
         curXML = rewardXML.children().(@level == lv);
         nextXML = rewardXML.children().(@level == lv + 1);
         this.txt_lv.text = lv.toString();
         this.belly = int(curXML.@pay);
         this.txt_belly.htmlText = StringUtil.substitute(Globalization.getString("user.25"),this.belly);
         this.txt_name.text = userDt.uname;
         if(nextXML.length() == 0)
         {
            this.txt_prize.text = "";
            this.lbl_prize.text = "";
            this.txt_reward.htmlText = Globalization.getString("user.92");
            this.txt_reward.textColor = 16711680;
         }
         else
         {
            this.txt_prize.text = String(nextXML.@pay);
            this.lbl_prize.text = Globalization.getString("user.27");
            this.txt_reward.textColor = 65280;
            this.txt_reward.htmlText = StringUtil.substitute(Globalization.getString("user.26"),int(curXML.@nextLv_need) / 10000);
         }
         value = String(achieve * Environment.USER_REWARD_BASE);
         len = value.length;
         i = len % 3;
         str = value.substr(0,i);
         while(i < len)
         {
            str += (i == 0 ? "" : ",") + value.substr(i,3);
            i += 3;
         }
         this.txt_value.text = str + "-";
         this.rewardIcon.setData(UrlManager.getRwardImgUrl(RolesManager.instance.getUserRewardIcon(userDt.utid)));
      }
   }
}

