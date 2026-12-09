package signActivity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PrizeSlot;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.createLabel;
   
   public class SignActivityWin extends PopUpWindow implements IModulePart
   {
      
      private var typeBox:UIBox;
      
      private var prizeBox:UIBox;
      
      private var num_sp:Sprite;
      
      public var btn_receive:Button;
      
      public var selectIndex:int;
      
      public var target:SignGiftItem;
      
      public function SignActivityWin()
      {
         super(554,390);
         this.setTitleImageData(AssetManager.getImgData("title_activitySign"),-15);
         var _loc1_:UISkin = UIManager.getUISkin("activitySign_bg");
         pane.addChild(_loc1_);
         var _loc2_:Label = createLabel("",13,13,460,pane,"left",TextFormatLib.format_0xFFED89_12px);
         this.num_sp = new Sprite();
         this.num_sp.x = 175;
         this.num_sp.y = 72;
         pane.addChild(this.num_sp);
         this.prizeBox = new UIBox();
         this.prizeBox.x = 20;
         this.prizeBox.y = 108;
         pane.addChild(this.prizeBox);
         _loc1_ = UIManager.getUISkin("bg_hero_normal");
         _loc1_.setSize(505,100);
         _loc1_.x = 18;
         _loc1_.y = 230;
         pane.addChild(_loc1_);
         this.typeBox = new UIBox();
         this.typeBox.x = 27;
         this.typeBox.y = 241;
         this.typeBox.rowSpace = 3;
         pane.addChild(this.typeBox);
         this.btn_receive = new Button("",TextFormatLib.format_0xFFB932_12px,114,UIManager.getMultiUISkin("activitySign_btn_recieve"));
         this.btn_receive.x = 210;
         this.btn_receive.y = 170;
         this.btn_receive.enabled = false;
         pane.addChild(this.btn_receive);
         var _loc3_:XML = XmlManager.getXml("festival_reward").children()[0];
         var _loc4_:Date = StringToDate.parseTimeStrToDate(_loc3_.@start_time);
         var _loc5_:Date = StringToDate.parseTimeStrToDate(_loc3_.@end_time);
         var _loc6_:String = StringUtil.substitute(Globalization.getString("ServiceChallenge.56"),_loc4_.fullYear,_loc4_.month + 1,_loc4_.date,_loc4_.hours);
         var _loc7_:String = StringUtil.substitute(Globalization.getString("ServiceChallenge.56"),_loc5_.fullYear,_loc5_.month + 1,_loc5_.date,_loc5_.hours);
         _loc2_.text = StringUtil.substitute(Globalization.getString("activitySign.1"),_loc6_,_loc7_);
         AppFacade.instance.registerMediator(new SignActivityMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SignActivityMediator.NAME);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         var _loc6_:SignGiftItem = null;
         var _loc7_:int = 0;
         this.target = null;
         clearAllChild(this.typeBox);
         this.addLoginDay(param2.toString());
         var _loc3_:XML = XmlManager.getXml("festival_reward").children()[0];
         var _loc4_:int = int(_loc3_.@prize_max);
         var _loc5_:int = 1;
         while(_loc5_ <= _loc4_)
         {
            _loc6_ = new SignGiftItem(_loc3_.attribute("day_" + _loc5_),_loc3_.attribute("prize_" + _loc5_),_loc3_.attribute("icon" + _loc5_),_loc5_);
            this.typeBox.addChild(_loc6_);
            _loc7_ = SignGiftItem.CANNOT_RECEIVE;
            if(param1 >> _loc5_ & 1)
            {
               _loc7_ = SignGiftItem.RECEIVED;
               if(!this.target && _loc5_ == _loc4_)
               {
                  this.target = _loc6_;
               }
            }
            else if(param2 >= int(_loc3_.attribute("day_" + _loc5_)))
            {
               _loc7_ = SignGiftItem.CAN_RECEIVE;
               if(!this.target)
               {
                  this.target = _loc6_;
               }
            }
            else
            {
               !this.target && (this.target = _loc6_);
            }
            _loc6_.updateState(_loc7_);
            _loc6_.addEventListener(MouseEvent.CLICK,this.selectPrizeHandler);
            _loc5_++;
         }
         if(_loc4_ < 7)
         {
            this.typeBox.x = 27 + 70 * (7 - _loc4_) / 2;
         }
         this.target.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function addLoginDay(param1:String) : void
      {
         var _loc5_:UISkin = null;
         clearAllChild(this.num_sp);
         var _loc2_:UISkin = UIManager.getUISkin("activitySign_logDay");
         this.num_sp.addChild(_loc2_);
         var _loc3_:int = param1.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = UIManager.getUISkin("activitySign_num" + param1.charAt(_loc4_));
            _loc5_.x = 127 + _loc4_ * 17 - (_loc3_ - 2) * 10;
            _loc5_.y = 5;
            this.num_sp.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      private function selectPrizeHandler(param1:MouseEvent) : void
      {
         var prizeID:int = 0;
         var xml:XML = null;
         var i:int = 0;
         var max:int = 0;
         var lv:int = 0;
         var curY:int = 0;
         var slot:PrizeSlot = null;
         var event:MouseEvent = param1;
         event.stopImmediatePropagation();
         this.target && (this.target.selected = false);
         this.target = SignGiftItem(event.currentTarget);
         this.target.selected = true;
         prizeID = this.target.prizeID;
         xml = XmlManager.getXml("online_reward_lib").children().(@id == prizeID)[0];
         i = 0;
         max = int(XmlManager.giftPrize[prizeID].attribute("max_prize"));
         lv = int(MainData.getInstance().groupData.roleModle.level);
         curY = 10;
         this.prizeBox.clearAllChild(this.prizeBox);
         while(i < max)
         {
            slot = new PrizeSlot();
            slot.setData(prizeID,i + 1,lv);
            this.prizeBox.addChild(slot);
            i++;
         }
         this.prizeBox.x = (this.width - max * 52) / 2;
         this.btn_receive.enabled = this.target.state == SignGiftItem.CAN_RECEIVE;
         this.selectIndex = this.target.index;
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import game.data.MainData;
import game.manager.AssetManager;
import game.manager.UIManager;
import game.manager.UrlManager;
import game.manager.XmlManager;
import game.xmlParsers.onLineReward.OnLineRewardManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import util.Globalization;
import util.createLabel;

class SignGiftItem extends Sprite
{
   
   public static const RECEIVED:int = 2;
   
   public static const CANNOT_RECEIVE:int = 1;
   
   public static const CAN_RECEIVE:int = 0;
   
   private var slot:Icon;
   
   private var lbl:Label;
   
   private var mc_recieve:UISkin;
   
   private var mc_select:UISkin;
   
   private var mc_canRecieve:MovieClip;
   
   public var state:int;
   
   public var day:int;
   
   public var prizeID:int;
   
   public var index:int;
   
   public function SignGiftItem(param1:int, param2:int, param3:String, param4:int)
   {
      var _loc10_:String = null;
      super();
      this.useHandCursor = true;
      this.buttonMode = true;
      var _loc5_:UISkin = UIManager.getUISkin("train_bg");
      _loc5_.setSize(67,83);
      addChild(_loc5_);
      this.slot = new Icon();
      this.slot.x = 10;
      this.slot.y = 4;
      addChild(this.slot);
      var _loc6_:int = int(XmlManager.giftPrize[param2].attribute("max_prize"));
      var _loc7_:String = "";
      var _loc8_:int = int(MainData.getInstance().groupData.roleModle.level);
      var _loc9_:int = 1;
      while(_loc9_ <= _loc6_)
      {
         _loc10_ = OnLineRewardManager.getRewardDetailInfoTips(param2,_loc9_,_loc8_);
         if(_loc10_ != "")
         {
            _loc7_ += _loc10_ + "\n";
         }
         _loc9_++;
      }
      _loc7_ += Globalization.getString("activitySign.2");
      this.slot.setToolTip(_loc7_);
      _loc5_ = UIManager.getUISkin("activitySign_lj");
      _loc5_.y = 59;
      addChild(_loc5_);
      this.lbl = createLabel("",32,60,14,this,"center",TextFormatLib.format_0xFFF600_11px);
      this.day = param1;
      this.prizeID = param2;
      this.index = param4;
      this.slot.setData(UrlManager.getActivitySignIMG(param3));
      this.lbl.text = param1.toString();
   }
   
   public function updateState(param1:int) : void
   {
      this.state = param1;
      switch(param1)
      {
         case CAN_RECEIVE:
            this.mc_canRecieve = this.mc_canRecieve || AssetManager.getMc("ActivitySignCanRecieveMC");
            this.mc_canRecieve.mouseChildren = false;
            this.mc_canRecieve.mouseEnabled = false;
            this.mc_canRecieve.x = -10;
            this.mc_canRecieve.y = -10;
            this.mc_canRecieve.parent || addChild(this.mc_canRecieve);
         case CANNOT_RECEIVE:
            if(Boolean(this.mc_recieve) && Boolean(this.mc_recieve.parent))
            {
               removeChild(this.mc_recieve);
            }
            break;
         case RECEIVED:
            if(Boolean(this.mc_recieve) && Boolean(this.mc_recieve.parent))
            {
               return;
            }
            this.mc_recieve = this.mc_recieve || UIManager.getUISkin("receieved");
            this.mc_recieve.x = 10;
            addChild(this.mc_recieve);
      }
   }
   
   public function set selected(param1:Boolean) : void
   {
      if(param1)
      {
         this.mc_select = this.mc_select || UIManager.getUISkin("selected_general");
         this.mc_select.setSize(77,93);
         this.mc_select.x = -5;
         this.mc_select.y = -5;
         this.mc_select.parent || addChild(this.mc_select);
      }
      else
      {
         this.mc_select && this.mc_select.parent && removeChild(this.mc_select);
      }
   }
   
   override public function get width() : Number
   {
      return 67;
   }
}
