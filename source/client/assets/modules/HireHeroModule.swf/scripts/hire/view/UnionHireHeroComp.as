package hire.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.view.comp.UnionHireOneComp;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UnionHireHeroComp extends UISprite
   {
      
      public var mainBack:UISkin;
      
      private var _heroList:UIBox;
      
      private var _btn_page:PageNavigatorEnhance;
      
      private var _herosData:Array;
      
      private var PAGENUM:uint = 8;
      
      private var sendHid:int;
      
      private var sendUid:int;
      
      private var rentBtn:Button;
      
      private var refreshBtn:Button;
      
      private var rentHeroHid:int;
      
      private var curHeroRentTimes:int;
      
      private var maxBellyNum:int;
      
      private var maxGoldRentNum:int;
      
      private var curMaxGoldNum:int;
      
      private var goldRentLb:Label;
      
      public function UnionHireHeroComp()
      {
         super();
         this.mainBack = UIManager.getUISkin("underGroundLightbg");
         this.mainBack.width = 550;
         this.mainBack.height = 360;
         this.addChild(this.mainBack);
         this._heroList = addChild(new UIBox()) as UIBox;
         this._heroList.lineMaxChildrenNumber = 4;
         this._heroList.rowMaxChildrenNumber = 2;
         this._heroList.rowSpace = 12;
         this._heroList.lineSpace = 10;
         this._heroList.x = 20 - 3;
         this._heroList.y = 11;
         this._btn_page = addChild(new PageNavigatorEnhance()) as PageNavigatorEnhance;
         this._btn_page.x = this.mainBack.x + 220;
         this._btn_page.y = 410 - 85;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.rentBtn = new Button(Globalization.getString("hireHero.7"),TextFormatLib.format_0xffed89_12px,70);
         this.rentBtn.x = 185;
         this.rentBtn.y = this.mainBack.y + 400 - 36;
         addChild(this.rentBtn);
         this.rentBtn.addEventListener(MouseEvent.CLICK,this.rentHeroHandler);
         this.refreshBtn = new Button(Globalization.getString("hireHero.8"),TextFormatLib.format_0xffed89_12px,90);
         this.refreshBtn.x = this.rentBtn.x + 88;
         this.refreshBtn.y = this.rentBtn.y;
         addChild(this.refreshBtn);
         this.refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
         this.goldRentLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.goldRentLb.x = 380;
         this.goldRentLb.y = 325;
         addChild(this.goldRentLb);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,{
            "index":param1.currentPage,
            "refresh":false
         });
      }
      
      public function setData(param1:Array) : void
      {
         var _loc2_:String = XmlManager.mountain_challengeXml.children().attribute("bellyRentCost");
         this.maxGoldRentNum = XmlManager.mountain_challengeXml.children().attribute("goldRentNum");
         var _loc3_:Array = _loc2_.split("|");
         this.maxBellyNum = _loc3_[0];
         this.curMaxGoldNum = param1.goldRentTimes;
         this.goldRentLb.text = StringUtil.substitute(Globalization.getString("hireHero.9"),this.maxGoldRentNum - this.curMaxGoldNum,this.maxGoldRentNum);
         this._herosData = param1;
         this._btn_page.init(param1.currentpage,param1.totalpage);
         this.rentHeroHid = param1.hid;
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:UnionHireOneComp = null;
         this._heroList.dispose();
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = 0;
         var _loc4_:int = int(this.PAGENUM);
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_] != null)
            {
               _loc6_ = new UnionHireOneComp();
               _loc6_.refresh(param1[_loc3_],param1.hid,this.maxBellyNum);
               this._heroList.addChild(_loc6_);
               _loc6_.addEventListener(MouseEvent.CLICK,this.selectUnionHandler);
            }
            _loc3_++;
         }
      }
      
      private function selectUnionHandler(param1:MouseEvent) : void
      {
         this.removeSelectBg();
         var _loc2_:UnionHireOneComp = param1.currentTarget as UnionHireOneComp;
         this.sendHid = _loc2_.selectHid;
         this.sendUid = _loc2_.userUid;
         this.curHeroRentTimes = _loc2_.alreadyRendTime;
         _loc2_.selectBg.visible = true;
         if(this.rentHeroHid == this.sendHid)
         {
            this.rentBtn.enabled = false;
         }
         else
         {
            this.rentBtn.enabled = true;
         }
      }
      
      private function removeSelectBg() : void
      {
         var _loc2_:UnionHireOneComp = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._heroList.numChildren)
         {
            _loc2_ = this._heroList.getChildAt(_loc1_) as UnionHireOneComp;
            _loc2_.selectBg.visible = false;
            _loc1_++;
         }
      }
      
      private function rentHeroHandler(param1:MouseEvent) : void
      {
         var okFun:Function;
         var costType:int = 0;
         var costNum:int = 0;
         var bellyStr:String = null;
         var goldStr:String = null;
         var goldArr:Array = null;
         var goldCostArr:Array = null;
         var goldCostNumArr:Array = null;
         var t:int = 0;
         var curCostIndex:int = 0;
         var costIndx:int = 0;
         var costGold:int = 0;
         var gr:String = null;
         var curArr:Array = null;
         var txt:String = null;
         var e:MouseEvent = param1;
         var curBellyStr:String = XmlManager.mountain_challengeXml.children().attribute("bellyRentCost");
         var bellyArr:Array = curBellyStr.split("|");
         var bellyNum:int = int(bellyArr[0]);
         var bellyCost:int = int(bellyArr[1]);
         if(bellyNum > this.curHeroRentTimes)
         {
            if(MainData.getInstance().userData.belly_num < bellyCost)
            {
               bellyStr = Globalization.getString("hireHero.10");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":bellyStr,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            costType = 0;
            costNum = bellyCost;
         }
         else
         {
            if(this.curMaxGoldNum == this.maxGoldRentNum)
            {
               gr = Globalization.getString("hireHero.11");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":gr,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            goldStr = XmlManager.mountain_challengeXml.children().attribute("goldRentCost");
            goldArr = goldStr.split(",");
            goldCostArr = [];
            goldCostNumArr = [];
            t = 0;
            while(t < goldArr.length)
            {
               curArr = goldArr[t].split("|");
               goldCostNumArr.push(curArr[0]);
               goldCostArr.push(curArr[1]);
               t++;
            }
            curCostIndex = this.curMaxGoldNum + 1;
            costIndx = goldCostNumArr.indexOf(String(curCostIndex));
            costGold = int(goldCostArr[costIndx]);
            if(this.curMaxGoldNum > int(goldCostNumArr[goldCostNumArr.length - 1]))
            {
               costGold = int(goldCostArr[goldCostArr.length - 1]);
            }
            if(MainData.getInstance().userData.gold_num < costGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hireHero.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            costNum = costGold;
            costType = 1;
         }
         if(this.sendUid == MainData.getInstance().userData.uid)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.13"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            return;
         }
         if(this.sendHid != 0)
         {
            okFun = function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.TO_RENTHERO_HIRE,{
                  "hid":sendHid,
                  "pageNum":_btn_page.currentPage,
                  "type":costType,
                  "num":costNum
               });
               sendHid = 0;
            };
            txt = "";
            if(costType == 0)
            {
               txt = StringUtil.substitute(Globalization.getString("hireHero.14"),costNum,Globalization.getString("Gl.44"));
            }
            else
            {
               txt = StringUtil.substitute(Globalization.getString("hireHero.14"),costNum,Globalization.getString("Gl.43"));
            }
            PopUpCenter.confirmWin(txt,okFun,null,0,true);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("hireHero.15"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         this.sendHid = 0;
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,{
            "index":1,
            "refresh":true
         });
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

