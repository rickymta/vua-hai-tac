package recharge
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.charity.manager.Charity;
   import game.modules.charity.manager.CharityManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.Globalization;
   
   public class PrizeListUI extends UISprite
   {
      
      private var box:UIBox;
      
      public var btn:Button;
      
      private var receievedUI:UISkin;
      
      public var itemArr:Array;
      
      public var playerNum:uint;
      
      public var charity:Charity;
      
      private var boxSP:UISprite;
      
      private var effectMC:MovieClip;
      
      private var prizeString:String = "";
      
      public function PrizeListUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("Charging_bg");
         _loc1_.width = 520;
         _loc1_.height = 67;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("Charging_gold");
         _loc2_.x = 90;
         _loc2_.y = 15;
         this.addChild(_loc2_);
         this.boxSP = new UISprite();
         this.addChild(this.boxSP);
         this.box = new UIBox();
         this.box.x = 196;
         this.box.y = 3;
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 4;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 3;
         addChild(this.box);
         this.btn = new Button(Globalization.getString("charging.10"));
         this.btn.mouseEnabled = false;
         this.btn.filters = [FilterLib.enbaleFilter];
         this.btn.x = 445;
         this.btn.y = 13;
         this.btn.width = 65;
         this.btn.visible = false;
         this.btn.name = "button_big";
         this.btn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         addChild(this.btn);
         this.effectMC = AssetManager.getMc("rewardtaskbtneffect");
         this.effectMC.mouseEnabled = false;
         this.effectMC.x = 445 + this.btn.width / 2;
         this.effectMC.y = 13 + this.btn.height / 2;
         this.effectMC.visible;
         addChild(this.effectMC);
         this.receievedUI = UIManager.getUISkin("realyGet");
         this.receievedUI.x = 445;
         this.receievedUI.y = 10;
         this.receievedUI.visible = false;
         addChild(this.receievedUI);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 185;
         _loc3_.y = 3;
         _loc3_.height = 60;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 425;
         _loc4_.y = 3;
         _loc4_.height = 60;
         addChild(_loc4_);
      }
      
      public function set rewardBoxX(param1:int) : void
      {
         this.box.x = param1;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < this.charity.item.length)
         {
            _loc4_ = String(this.charity.item[_loc3_]).split("|");
            _loc5_ = new Object();
            _loc5_.itemTempId = _loc4_[0];
            _loc5_.num = _loc4_[1];
            _loc2_.push(_loc5_);
            _loc3_++;
         }
         if(MainData.getInstance().bagData.userBag.checkBagIsFull(_loc2_))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("charging.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CHARITY_FETCH,[this.charity.id,this.prizeString]);
      }
      
      public function setState(param1:int) : void
      {
         if(param1 == 1)
         {
            this.btn.mouseEnabled = false;
            this.btn.filters = [FilterLib.enbaleFilter];
            this.btn.text = Globalization.getString("charging.10");
            this.receievedUI.visible = false;
            this.btn.visible = true;
            this.effectMC.visible = false;
         }
         else if(param1 == 2)
         {
            this.btn.filters = [];
            this.btn.mouseEnabled = true;
            this.btn.text = Globalization.getString("charging.10");
            this.receievedUI.visible = false;
            this.btn.visible = true;
            this.effectMC.visible = true;
         }
         else if(param1 == 3)
         {
            this.btn.mouseEnabled = false;
            this.btn.filters = [FilterLib.enbaleFilter];
            this.btn.text = Globalization.getString("charging.11");
            this.btn.visible = false;
            this.receievedUI.visible = true;
            this.effectMC.visible = false;
         }
      }
      
      public function itemToBag() : void
      {
         var _loc1_:Point = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc5_:Object = null;
         if(Boolean(this.itemArr) && this.itemArr.length > 0)
         {
            _loc1_ = BottomCapabilityMediator(Facade.getInstance().retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < this.itemArr.length)
            {
               _loc4_ = new Point(this.itemArr[_loc3_ + 1].x,this.itemArr[_loc3_ + 1].y);
               _loc5_ = {
                  "tempId":this.itemArr[_loc3_],
                  "point":this.itemArr[_loc3_ + 1].localToGlobal(_loc4_)
               };
               _loc2_.push(_loc5_);
               _loc3_ += 2;
            }
            AppFacade.instance.sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
               "itemInfo":_loc2_,
               "bagPoint":_loc1_
            });
         }
      }
      
      public function getRewardTips(param1:int, param2:int) : String
      {
         switch(param1)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("charging.12"),param2);
            case 2:
               return StringUtil.substitute(Globalization.getString("charging.13"),param2);
            case 3:
               return StringUtil.substitute(Globalization.getString("charging.14"),param2);
            default:
               return "";
         }
      }
      
      public function getRewardImg(param1:int, param2:int = 0) : *
      {
         var _loc3_:IBasicInterface = null;
         switch(param1)
         {
            case 1:
               return UIManager.getUISkin("gift_belly");
            case 2:
               return UIManager.getUISkin("gift_experence");
            case 3:
               return UIManager.getUISkin("gift_prestige");
            case 7:
               _loc3_ = ItemManager.getInstance().getItemTemplate(param2.toString());
               return UrlManager.getItemImgUrl(_loc3_.itemSmall);
            default:
               return;
         }
      }
      
      private function parseColor(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      public function setData(param1:Charity) : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         var _loc5_:UISkin = null;
         var _loc6_:PrizeSlot = null;
         var _loc7_:Object = null;
         var _loc8_:Array = null;
         var _loc9_:IBasicInterface = null;
         var _loc10_:String = null;
         this.charity = param1;
         this.prizeString = "";
         if(param1.received)
         {
            this.setState(3);
         }
         else if(!param1.received && param1.rechargegold <= CharityManager.getInstance().charity)
         {
            this.setState(2);
         }
         else if(!param1.received && param1.rechargegold > CharityManager.getInstance().charity)
         {
            this.setState(1);
         }
         while(this.boxSP.numChildren > 0)
         {
            this.boxSP.removeChildAt(0);
         }
         if(param1.rechargegold >= 10000)
         {
            _loc2_ = Math.floor(param1.rechargegold / 10000) + Globalization.getString("rank.1");
         }
         else
         {
            _loc2_ = "" + param1.rechargegold;
         }
         var _loc3_:int = _loc2_.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            if(Globalization.getString("rank.1") == _loc2_.substr(_loc4_,1))
            {
               _loc5_ = UIManager.getUISkin("Charging_wan");
            }
            else
            {
               _loc5_ = UIManager.getUISkin("Charging_" + _loc2_.substr(_loc4_,1));
            }
            _loc5_.x = _loc4_ * 16;
            this.boxSP.addChild(_loc5_);
            _loc4_++;
         }
         this.boxSP.x = 20;
         this.boxSP.y = 18;
         while(this.box.numChildren > 0)
         {
            this.box.removeChildAt(0);
         }
         if(param1.belly != 0)
         {
            _loc6_ = new PrizeSlot();
            _loc7_ = {};
            _loc7_.num = param1.belly;
            _loc7_.img = this.getRewardImg(1);
            _loc7_.tips = this.getRewardTips(1,int(param1.belly));
            _loc6_.setData(_loc7_,true);
            this.box.addChild(_loc6_);
            this.prizeString += Globalization.getString("charging.3") + StringUtil.substitute(Globalization.getString("charging.12"),param1.belly) + "\n";
         }
         if(param1.experience != 0)
         {
            _loc6_ = new PrizeSlot();
            _loc7_ = {};
            _loc7_.num = param1.experience;
            _loc7_.img = this.getRewardImg(2);
            _loc7_.tips = this.getRewardTips(2,int(param1.experience));
            _loc6_.setData(_loc7_,true);
            this.box.addChild(_loc6_);
            this.prizeString += Globalization.getString("charging.3") + StringUtil.substitute(Globalization.getString("charging.13"),param1.experience) + "\n";
         }
         if(param1.prestige != 0)
         {
            _loc6_ = new PrizeSlot();
            _loc7_ = {};
            _loc7_.num = param1.prestige;
            _loc7_.img = this.getRewardImg(3);
            _loc7_.tips = this.getRewardTips(3,int(param1.prestige));
            _loc6_.setData(_loc7_,true);
            this.box.addChild(_loc6_);
            this.prizeString += Globalization.getString("charging.3") + StringUtil.substitute(Globalization.getString("charging.14"),param1.prestige) + "\n";
         }
         _loc4_ = 0;
         while(_loc4_ < param1.item.length)
         {
            if(this.box.numChildren > 4)
            {
               _loc8_ = param1.item[_loc4_].split("|");
               _loc9_ = ItemManager.getInstance().getItemTemplate(String(_loc8_[0]));
               _loc10_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc9_.quality));
               this.prizeString += Globalization.getString("charging.3") + "<font color=\'" + this.parseColor(uint(_loc10_)) + "\'>[" + _loc9_.name + "]</font>*" + _loc8_[1] + "\n";
            }
            else
            {
               _loc6_ = new PrizeSlot();
               _loc7_ = {};
               _loc8_ = param1.item[_loc4_].split("|");
               _loc7_.num = int(_loc8_[1]);
               _loc7_.img = this.getRewardImg(7,_loc8_[0]);
               _loc7_.tips = this.getRewardTips(7,int(_loc8_[1]));
               _loc7_.itemTempID = int(_loc8_[0]);
               _loc6_.setData(_loc7_,true);
               this.box.addChild(_loc6_);
               _loc9_ = ItemManager.getInstance().getItemTemplate(String(_loc8_[0]));
               _loc10_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc9_.quality));
               this.prizeString += Globalization.getString("charging.3") + "<font color=\'" + _loc10_ + "\'>[" + _loc9_.name + "]</font>*" + _loc8_[1] + "\n";
            }
            _loc4_++;
         }
      }
   }
}

