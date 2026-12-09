package hire.view.comp
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.view.HeroCanHireWin;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MyHireHeroOneComp extends UISprite
   {
      
      private var backTimeLb:Label;
      
      private var fixMoneyLb:Label;
      
      private var hireMoneyLb:Label;
      
      private var changeHeroBtn:Button;
      
      public var resetHeroBtn:Button;
      
      private var heroSlot:Icon;
      
      private var sayBtn:Button;
      
      private var cTimer:CountTimer;
      
      public var changeHid:int;
      
      private var slotBg:UISkin;
      
      private var selectSlotNum:int;
      
      public var openNeedVip:int;
      
      public var openNeedGold:int;
      
      public var unOpenSlotIndex:int;
      
      public var replaceCDTime:Number;
      
      public var replaceNum:int;
      
      public var replaceCost:int = 0;
      
      public var replaceType:int;
      
      private var timeIncome:int;
      
      private var hireIncome:int;
      
      public var lookMsg:Boolean;
      
      public var curMsg:String;
      
      private var btsp:Sprite;
      
      private var fightArr:Array = [];
      
      private var lockSp:Sprite;
      
      private var isHeroBack:Boolean;
      
      private var alreadyResetNum:int;
      
      private var sendHeroHireTime:Number;
      
      public function MyHireHeroOneComp(param1:Number, param2:int, param3:Array)
      {
         super();
         this.replaceCDTime = param1;
         this.replaceNum = param2;
         this.fightArr = param3;
         this.slotBg = UIManager.getUISkin("group_bg");
         this.slotBg.x = 0;
         this.slotBg.y = 0;
         addChild(this.slotBg);
         this.slotBg.width = 50;
         this.slotBg.height = 50;
         this.heroSlot = new Icon();
         this.heroSlot.x = this.slotBg.x;
         this.heroSlot.y = this.slotBg.y;
         this.heroSlot.setMask(50,50);
         addChild(this.heroSlot);
         this.backTimeLb = new Label("",TextFormatLib.format_0xFF0000_12px);
         this.backTimeLb.x = this.heroSlot.x + this.heroSlot.width + 25;
         this.backTimeLb.y = this.heroSlot.y;
         addChild(this.backTimeLb);
         this.fixMoneyLb = new Label("",TextFormatLib.gold_12px);
         this.fixMoneyLb.x = this.backTimeLb.x;
         this.fixMoneyLb.y = this.backTimeLb.y + 20;
         addChild(this.fixMoneyLb);
         this.hireMoneyLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.hireMoneyLb.x = this.backTimeLb.x;
         this.hireMoneyLb.y = this.fixMoneyLb.y + 20;
         addChild(this.hireMoneyLb);
         this.changeHeroBtn = new Button(Globalization.getString("hireHero.30"),TextFormatLib.format_0xffed89_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.changeHeroBtn.setTextOffset(0,-3);
         this.changeHeroBtn.x = this.heroSlot.x + 320;
         this.changeHeroBtn.y = this.heroSlot.y + 10;
         addChild(this.changeHeroBtn);
         this.changeHeroBtn.addEventListener(MouseEvent.CLICK,this.changeHandler);
         this.resetHeroBtn = new Button(Globalization.getString("peeknessFight.1"),TextFormatLib.format_0xffed89_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.resetHeroBtn.setTextOffset(0,-3);
         this.resetHeroBtn.x = this.heroSlot.x + 320;
         this.resetHeroBtn.y = this.heroSlot.y + 10 + 30;
         addChild(this.resetHeroBtn);
         this.resetHeroBtn.addEventListener(MouseEvent.CLICK,this.resetHandler);
         this.sayBtn = new Button(Globalization.getString("hireHero.31"),TextFormatLib.format_0xffed89_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.sayBtn.setTextOffset(0,-3);
         this.sayBtn.x = this.heroSlot.x - 10;
         this.sayBtn.y = this.heroSlot.y + this.heroSlot.height + 5;
         addChild(this.sayBtn);
         this.sayBtn.visible = false;
         this.sayBtn.addEventListener(MouseEvent.CLICK,this.sayHandler);
         this.btsp = new Sprite();
         var _loc4_:UISkin = UIManager.getUISkin("HireSetBtn");
         var _loc5_:ImgButton = new ImgButton(UIManager.getMultiUISkin("HireAddIcon"));
         _loc5_.x = 15;
         _loc5_.y = 15;
         this.btsp.addChild(_loc4_);
         this.btsp.addChild(_loc5_);
         this.btsp.x = this.slotBg.x;
         this.btsp.y = this.slotBg.y;
         addChild(this.btsp);
         this.btsp.visible = false;
         this.cTimer = new CountTimer();
         this.cTimer.addEventListener(CountTimer.EVENT_TIMER,this.timeUpdataHandler);
         this.cTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.timeCompleteHandler);
         this.cTimer.stop();
         this.lockSp = new Sprite();
         var _loc6_:UISkin = UIManager.getUISkin("lock");
         this.lockSp.x = 13;
         this.lockSp.y = 11;
         this.lockSp.buttonMode = true;
         this.lockSp.visible = false;
         this.lockSp.addChild(_loc6_);
         this.lockSp.addEventListener(MouseEvent.CLICK,this.openSlotHander);
         addChild(this.lockSp);
      }
      
      private function timeUpdataHandler(param1:Event) : void
      {
         this.backTimeLb.text = Globalization.getString("hireHero.32") + this.cTimer.nextTimeFormat;
      }
      
      private function timeCompleteHandler(param1:Event) : void
      {
         this.cTimer.stop();
      }
      
      public function setHeroData(param1:Object, param2:String = "", param3:Boolean = false) : void
      {
         var limitResetNum:int = 0;
         var curHtid:int = 0;
         var heroHeadStr:String = null;
         var dayNum:Number = NaN;
         var conTime:Number = NaN;
         var endNum:Number = NaN;
         var nowNum:Number = NaN;
         var curNum:Number = NaN;
         var costArr:Array = null;
         var curObj:Object = param1;
         var costStr:String = param2;
         var lastOpen:Boolean = param3;
         if(Boolean(curObj) && curObj.hasOwnProperty("slotIndex"))
         {
            this.selectSlotNum = curObj.slotIndex;
         }
         this.btsp.visible = false;
         this.lookMsg = false;
         if(!lastOpen)
         {
            this.resetHeroBtn.visible = true;
            this.changeHid = curObj.hid;
            if(this.changeHid != 0)
            {
               this.alreadyResetNum = int(curObj.resetHeroTimes);
               curHtid = int(curObj.htid);
               heroHeadStr = XmlManager.heroTemplete.children().(@htid == curHtid).attribute("headId");
               this.heroSlot.setData(UrlManager.getHeroUrl(heroHeadStr));
               dayNum = Number(XmlManager.mountain_challengeXml.children().attribute("backTime"));
               conTime = 60 * 60 * 24 * 1000 * dayNum;
               endNum = curObj.upload_time * 1000 + conTime;
               this.sendHeroHireTime = curObj.upload_time;
               nowNum = Number(TimeManager.getInstance().getTime());
               curNum = Number((endNum - nowNum) / 1000);
               if(curNum > 2)
               {
                  this.cTimer.start(curNum);
                  this.isHeroBack = false;
                  this.resetHeroBtn.enabled = true;
                  this.resetHeroBtn.setToolTip(Globalization.getString("peeknessFight.6"));
               }
               else
               {
                  this.backTimeLb.text = Globalization.getString("hireHero.33");
                  this.isHeroBack = true;
                  this.resetHeroBtn.enabled = false;
               }
               this.timeIncome = curObj.income["timeIncome"];
               this.hireIncome = curObj.income["rentIncome"];
               if(this.timeIncome != 0 || this.hireIncome != 0)
               {
                  this.resetHeroBtn.filters = [FilterLib.enbaleFilter];
                  this.resetHeroBtn.removeEventListener(MouseEvent.CLICK,this.resetHandler);
                  this.resetHeroBtn.setToolTip(Globalization.getString("peeknessFight.7"));
               }
               this.fixMoneyLb.text = Globalization.getString("hireHero.34") + this.timeIncome;
               this.hireMoneyLb.text = Globalization.getString("hireHero.35") + this.hireIncome;
               this.sayBtn.visible = true;
               if(curObj.message != "")
               {
                  this.lookMsg = true;
                  this.sayBtn.text = Globalization.getString("hireHero.36");
                  this.curMsg = curObj.message;
               }
               else
               {
                  this.sayBtn.text = Globalization.getString("hireHero.31");
                  this.lookMsg = false;
                  this.curMsg = curObj.message;
               }
               this.changeHeroBtn.visible = true;
            }
            else
            {
               this.btsp.visible = true;
               this.btsp.buttonMode = true;
               this.btsp.addEventListener(MouseEvent.CLICK,this.setHeroHandler);
               this.fixMoneyLb.text = Globalization.getString("hireHero.38");
               this.changeHeroBtn.visible = false;
               this.resetHeroBtn.visible = false;
            }
            limitResetNum = int(XmlManager.mountain_challengeXml.children()[0].attribute("refreshNum"));
            if(this.alreadyResetNum >= limitResetNum)
            {
               this.resetHeroBtn.filters = [FilterLib.enbaleFilter];
               this.resetHeroBtn.removeEventListener(MouseEvent.CLICK,this.resetHandler);
               this.resetHeroBtn.setToolTip(Globalization.getString("peeknessFight.8"));
            }
         }
         else
         {
            costArr = costStr.split("|");
            this.openNeedVip = costArr[1];
            this.openNeedGold = costArr[2];
            this.unOpenSlotIndex = costArr[0];
            this.fixMoneyLb.text = StringUtil.substitute(Globalization.getString("hireHero.1"),costArr[1],costArr[2],costArr[0]);
            this.lockSp.visible = true;
            this.changeHeroBtn.visible = false;
            this.resetHeroBtn.visible = false;
         }
      }
      
      private function openSlotHander(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TO_OPEN_SLOTNUM_HIRE,param1.currentTarget.parent);
      }
      
      private function setHeroHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(HeroCanHireWin.NAME))
         {
            PopUpCenter.removePopUp(HeroCanHireWin.NAME);
         }
         var _loc2_:HeroCanHireWin = new HeroCanHireWin(this.replaceType,this.replaceCost,this.fightArr);
         PopUpCenter.addPopUp(HeroCanHireWin.NAME,_loc2_,true,true);
         AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX,{
            "slot":this.selectSlotNum,
            "rpNum":this.replaceNum
         });
         _loc2_.initShowItem(MainData.getInstance().groupData.heroListWithoutRoleHero);
      }
      
      private function changeHandler(param1:MouseEvent) : void
      {
         var _loc10_:HeroCanHireWin = null;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:Array = null;
         var _loc17_:Array = null;
         var _loc18_:Array = null;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:Array = null;
         var _loc23_:String = null;
         if(this.timeIncome != 0 || this.hireIncome != 0)
         {
            _loc11_ = Globalization.getString("hireHero.39");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc11_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:Number = this.replaceCDTime * 1000;
         var _loc3_:Number = int(XmlManager.mountain_challengeXml.children().attribute("replaceTimeLimit")) * 60;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         var _loc5_:int = (_loc4_ - _loc2_) / 1000;
         if(_loc5_ < _loc3_)
         {
            _loc12_ = int(_loc3_ - _loc5_) / 60;
            if(_loc12_ > 0)
            {
               _loc13_ = int(_loc3_ - _loc5_) - _loc12_ * 60;
            }
            else
            {
               _loc13_ = int(_loc3_ - _loc5_);
            }
            _loc11_ = StringUtil.substitute(Globalization.getString("hireHero.40"),_loc12_,_loc13_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc11_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc6_:String = XmlManager.mountain_challengeXml.children().attribute("replaceBellyCost");
         var _loc7_:Array = _loc6_.split("|");
         var _loc8_:int = int(_loc7_[0]);
         var _loc9_:int = int(_loc7_[1]);
         if(this.isHeroBack)
         {
            if(PopUpCenter.containsWin(HeroCanHireWin.NAME))
            {
               PopUpCenter.removePopUp(HeroCanHireWin.NAME);
            }
            _loc10_ = new HeroCanHireWin(0,0,this.fightArr);
            PopUpCenter.addPopUp(HeroCanHireWin.NAME,_loc10_,true,true);
            AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX,{
               "slot":this.selectSlotNum,
               "rpNum":this.replaceNum
            });
            _loc10_.initShowItem(MainData.getInstance().groupData.heroListWithoutRoleHero);
            return;
         }
         if(this.replaceNum < _loc8_)
         {
            if(MainData.getInstance().userData.belly_num < _loc9_)
            {
               _loc14_ = Globalization.getString("hireHero.41");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc14_,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this.replaceCost = _loc9_;
            this.replaceType = 0;
         }
         else
         {
            _loc15_ = XmlManager.mountain_challengeXml.children().attribute("replaceGoldCost");
            _loc16_ = _loc15_.split(",");
            _loc17_ = [];
            _loc18_ = [];
            _loc19_ = 0;
            while(_loc19_ < _loc16_.length)
            {
               _loc22_ = _loc16_[_loc19_].split("|");
               _loc18_.push(_loc22_[0]);
               _loc17_.push(_loc22_[1]);
               _loc19_++;
            }
            _loc20_ = _loc18_.indexOf(String(this.replaceNum));
            _loc21_ = int(_loc17_[_loc20_]);
            if(this.replaceNum > _loc18_[_loc18_.length - 1])
            {
               _loc21_ = int(_loc17_[_loc17_.length - 1]);
            }
            if(MainData.getInstance().userData.gold_num < _loc21_)
            {
               _loc23_ = Globalization.getString("hireHero.42");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc23_,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this.replaceCost = _loc21_;
            this.replaceType = 1;
         }
         if(PopUpCenter.containsWin(HeroCanHireWin.NAME))
         {
            PopUpCenter.removePopUp(HeroCanHireWin.NAME);
         }
         _loc10_ = new HeroCanHireWin(this.replaceType,this.replaceCost,this.fightArr);
         PopUpCenter.addPopUp(HeroCanHireWin.NAME,_loc10_,true,true);
         AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX,{
            "slot":this.selectSlotNum,
            "rpNum":this.replaceNum
         });
         _loc10_.initShowItem(MainData.getInstance().groupData.heroListWithoutRoleHero);
      }
      
      private function resetHandler(param1:MouseEvent) : void
      {
         var dayNum:Number;
         var resetCost:Number;
         var conTime:Number;
         var nowNum:Number;
         var curNum:Number;
         var strTips:String;
         var costNum:int = 0;
         var str:String = null;
         var e:MouseEvent = param1;
         if(this.timeIncome != 0 || this.hireIncome != 0)
         {
            str = Globalization.getString("peeknessFight.2");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":str,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         dayNum = Number(XmlManager.mountain_challengeXml.children().attribute("backTime"));
         resetCost = Number(XmlManager.mountain_challengeXml.children().attribute("refreshCost"));
         conTime = 24 * dayNum;
         nowNum = Number(TimeManager.getInstance().getTime());
         curNum = Math.ceil((nowNum - this.sendHeroHireTime * 1000) / 1000 / (60 * 60));
         costNum = Math.ceil(curNum / conTime * resetCost);
         if(MainData.getInstance().userData.gold_num < costNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.38"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         strTips = StringUtil.substitute(Globalization.getString("peeknessFight.5"),costNum,dayNum);
         PopUpCenter.confirmWin(strTips,function okfun():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PEEKNESS_RESETHERO,{
               "slot":selectSlotNum,
               "goldCost":costNum
            });
         },null,0,true);
      }
      
      private function sayHandler(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:HireSayWin = null;
         var _loc2_:MyHireHeroOneComp = param1.currentTarget.parent as MyHireHeroOneComp;
         if(_loc2_.lookMsg)
         {
            _loc3_ = Globalization.getString("hireHero.43") + _loc2_.curMsg;
            PopUpCenter.alertWin(_loc3_);
         }
         else
         {
            _loc4_ = new HireSayWin();
            AppFacade.instance.sendNotification(NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX,{
               "slot":this.selectSlotNum,
               "rpNum":this.replaceNum
            });
            PopUpCenter.addPopUp(HireSayWin.NAME,_loc4_,true,true);
         }
      }
   }
}

