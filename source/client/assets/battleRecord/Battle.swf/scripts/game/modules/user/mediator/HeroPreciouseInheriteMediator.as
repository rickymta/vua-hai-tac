package game.modules.user.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.modules.user.HeroPreciouseInheritConst;
   import game.modules.user.model.HeroPreciouseInheritProxy;
   import game.modules.user.model.RequestInheritPreciouseADT;
   import game.modules.user.view.preciouseInherite.HeroPreciouseInheritInfoWindow;
   import game.modules.user.view.preciouseInherite.HeroPreciouseInheriteUI;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.ChineseString;
   
   public class HeroPreciouseInheriteMediator extends PirateMediator
   {
      
      private static const TEMPLETE_ID:uint = 120010;
      
      private static const USE_ITEM:uint = 1;
      
      private static const USE_GOLD:uint = 0;
      
      public static const NAME:String = "HeroPreciouseInheriteMediator";
      
      private var leftSelectid:uint;
      
      private var rightSelectid:uint;
      
      private var radioSelected:uint = 1;
      
      private var disposed:Boolean;
      
      private var expWillLost:Boolean;
      
      private var expLostValue:Number;
      
      private var totalExpFromInheriter:Number;
      
      private var afterInheriterLevelCurrentExp:Number;
      
      private var toLevel:uint;
      
      private const inheritPercent:Number = 0.1;
      
      private const goldCost:uint = 150;
      
      private var totalExpCanGet:uint;
      
      public function HeroPreciouseInheriteMediator()
      {
         super(NAME);
      }
      
      public function ini(param1:uint = 0) : void
      {
         this.leftSelectid = param1;
         this.checkDataAvialable(this.onDataComplete);
      }
      
      public function onDataComplete() : void
      {
         this.createNewWindow();
         this.addButtonListers();
         this.refreshWindow();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PRECIOUSE_INHERIT_SUCCESS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PRECIOUSE_INHERIT_SUCCESS:
               this.refreshWindow();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().bagData];
      }
      
      override public function onRemove() : void
      {
         this.disposed = true;
         super.onRemove();
         if(this.ui)
         {
            this.ui.close();
         }
         this.setViewComponent(null);
      }
      
      private function refreshWindow() : void
      {
         var _loc1_:Vector.<HeroDetailData> = MainData.getInstance().groupData.canPreciouseInheritHeroes;
         var _loc2_:Vector.<HeroDetailData> = MainData.getInstance().groupData.canBePreciouseInheritHeroes;
         this.ui.leftList.refresh(_loc1_);
         this.ui.rightList.refresh(_loc2_);
         var _loc3_:int = MainData.getInstance().bagData.userBag.getItemGridByTempID(TEMPLETE_ID);
         if(_loc3_ == -1 || MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_).item_num < 1)
         {
            this.ui.line02.text = HeroPreciouseInheritConst.PRECIOUSE_INHERIT_1 + " 0/1";
         }
         else
         {
            this.ui.line02.text = HeroPreciouseInheritConst.PRECIOUSE_INHERIT_1 + MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_).item_num + " /1";
         }
         var _loc4_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         if((Boolean(_loc4_)) && !_loc4_.isRole)
         {
            this.ui.leftList.setSelectByHtid(MainData.getInstance().groupData.indexHeroByid(this.leftSelectid).htid);
         }
         else
         {
            this.ui.leftList.setSelectByPostion(0,1);
         }
         var _loc5_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.rightSelectid);
         if((Boolean(_loc5_)) && !_loc5_.isRole)
         {
            this.ui.rightList.setSelectByHtid(MainData.getInstance().groupData.indexHeroByid(this.rightSelectid).htid);
         }
         else
         {
            this.emptyRightSelectHeroInfo();
         }
         if(this.radioSelected == USE_ITEM)
         {
            this.ui.radio1.isCheck = true;
         }
         else
         {
            this.ui.radio2.isCheck = true;
         }
      }
      
      private function emptyRightSelectHeroInfo() : void
      {
         this.rightSelectid = 0;
         this.ui.toSlot.reset();
         this.ui.toSlot.removeImage();
         this.ui.toLevelBefor.text = "Lv.0";
         this.ui.toLevelAfter.text = "Lv.0";
         this.ui.preciouseInfo.text = HeroPreciouseInheritConst.PRECIOUSE_INHERIT_0;
         this.ui.SkinableLabelProgressBar2.updateProgress(0,false);
         this.ui.SkinableLabelProgressBar2.titleString("");
         this.ui.line12.htmlText = StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_16,this.goldCost);
      }
      
      private function addButtonListers() : void
      {
         this.ui.inheritButton.addEventListener(MouseEvent.CLICK,this.onClickInheritButton);
         this.ui.detailInfoButton.addEventListener(MouseEvent.CLICK,this.onClickDetailInfoButton);
         this.ui.leftList.selectedChangeCallBack = this.onLeftListSelect;
         this.ui.rightList.selectedChangeCallBack = this.onRightListSelect;
         this.ui.radio1.addEventListener(ButtonEvent.Button_turnOn,this.onRadio1TurnOn);
         this.ui.radio2.addEventListener(ButtonEvent.Button_turnOn,this.onRadio2TurnOn);
      }
      
      private function createNewWindow() : void
      {
         if(PopUpCenter.containsWin(HeroPreciouseInheriteUI.NAME))
         {
            PopUpCenter.removePopUp(HeroPreciouseInheriteUI.NAME);
         }
         this.setViewComponent(new HeroPreciouseInheriteUI());
         this.ui.closeHander = this.onUIClose;
         PopUpCenter.addPopUp(HeroPreciouseInheriteUI.NAME,this.ui,true,true);
      }
      
      private function refreshLeftSelectedInfo() : void
      {
         var _loc3_:uint = 0;
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         if(_loc1_)
         {
            this.ui.fromSlot.tid = _loc1_.htid;
            this.ui.fromLevelBefor.text = _loc1_.preciousLevelString;
            _loc3_ = _loc1_.preciousNextLevelExp;
            if(Math.floor(_loc1_.preciousCurrentExp) / _loc3_ < this.ui.SkinableLabelProgressBar1.currentPencent)
            {
               this.ui.SkinableLabelProgressBar1.updateProgressByVal(0,_loc3_,false);
            }
            this.ui.SkinableLabelProgressBar1.updateProgressByVal(Math.floor(_loc1_.preciousCurrentExp),_loc3_,true);
            this.ui.SkinableLabelProgressBar1.titleString(ChineseString.desNumInSingle(Math.floor(_loc1_.preciousCurrentExp)) + "/" + ChineseString.desNumInSingle(_loc3_));
         }
      }
      
      private function canInherite() : int
      {
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.rightSelectid);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         if(Boolean(_loc2_) && Boolean(_loc1_))
         {
            if(_loc1_.totalPreciouseExp >= _loc2_.totalPreciouseExp)
            {
               return 1;
            }
            if(_loc1_.preciousLevel >= Environment.PRECIOUSE_MAX_LEVEL && _loc1_.preciousLevel >= _loc1_.preciousMaxReachLevel)
            {
               return 4;
            }
            if(_loc1_.preciousLevel >= _loc1_.preciousMaxReachLevel)
            {
               return 2;
            }
            if(_loc1_.preciousLevel >= Environment.PRECIOUSE_MAX_LEVEL)
            {
               return 3;
            }
            return 0;
         }
         return -1;
      }
      
      private function expOverMaxType() : int
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = false;
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.rightSelectid);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         var _loc3_:uint = Math.ceil(_loc2_.totalPreciouseExp * this.inheritPercent);
         var _loc4_:uint = _loc3_ + _loc1_.totalPreciouseExp;
         var _loc5_:uint = HeroDataUtil.preciouseExpToLevel(_loc1_.htid,_loc4_);
         var _loc6_:int = 0;
         if(_loc4_ > _loc2_.totalPreciouseExp)
         {
            _loc7_ = true;
            _loc6_ = 1;
         }
         if(_loc5_ > _loc1_.preciousMaxReachLevel)
         {
            _loc8_ = true;
            _loc6_ = 2;
         }
         if(_loc5_ > Environment.PRECIOUSE_MAX_LEVEL)
         {
            _loc9_ = true;
            _loc6_ = 3;
         }
         if(_loc7_ && _loc8_)
         {
            _loc10_ = true;
            _loc6_ = 4;
         }
         if(_loc7_ && _loc9_)
         {
            _loc11_ = true;
            _loc6_ = 5;
         }
         if(_loc7_ && _loc8_ && _loc9_)
         {
            _loc12_ = true;
            _loc6_ = 6;
         }
         return _loc6_;
      }
      
      private function refreshRightSelectedInfoNew() : void
      {
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.rightSelectid);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
         this.totalExpFromInheriter = Math.ceil(_loc2_.totalPreciouseExp * this.inheritPercent);
         var _loc3_:uint = this.totalExpFromInheriter + _loc1_.totalPreciouseExp;
         this.toLevel = HeroDataUtil.preciouseExpToLevel(_loc1_.htid,_loc3_);
         var _loc4_:uint = Math.min(_loc1_.preciousMaxReachLevel,Environment.PRECIOUSE_MAX_LEVEL);
         var _loc5_:uint = HeroDataUtil.indexPreciouseLevelNeedTotalExp(_loc1_.htid,_loc4_) - 1;
         var _loc6_:int = this.canInherite();
         this.ui.toSlot.tid = _loc1_.htid;
         this.ui.toLevelBefor.text = "Lv." + _loc1_.preciousLevel;
         if(_loc6_ != -1)
         {
            if(_loc6_ == 0)
            {
               _loc9_ = this.expOverMaxType();
               if(_loc9_ == 0)
               {
                  _loc8_ = this.totalExpFromInheriter;
                  this.expLostValue = 0;
               }
               else
               {
                  this.expLostValue = this.totalExpFromInheriter + _loc1_.totalPreciouseExp - Math.min(_loc2_.totalPreciouseExp,_loc5_);
               }
               this.totalExpCanGet = this.totalExpFromInheriter - this.expLostValue;
               _loc10_ = int(HeroDataUtil.preciouseExpToLevel(_loc1_.htid,_loc1_.totalPreciouseExp + this.totalExpCanGet));
               _loc11_ = HeroDataUtil.indexPreciouseLevelNeedExp(_loc1_.htid,_loc10_);
               _loc12_ = 0;
               if(_loc10_ > 0)
               {
                  _loc12_ = HeroDataUtil.indexPreciouseLevelNeedTotalExp(_loc1_.htid,_loc10_ - 1);
               }
               this.toLevel = _loc10_;
               _loc13_ = this.totalExpCanGet + _loc1_.totalPreciouseExp - _loc12_;
               this.ui.preciouseInfo.text = HeroPreciouseInheritConst.PRECIOUSE_INHERIT_0 + this.expLostValue;
               this.ui.line12.htmlText = StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_16,this.goldCost);
               this.ui.toLevelAfter.text = "Lv." + _loc10_;
               this.ui.SkinableLabelProgressBar2.updateProgressByVal(Math.floor(_loc13_),_loc11_,true);
               this.ui.SkinableLabelProgressBar2.titleString(ChineseString.desNumInSingle(Math.floor(_loc13_)) + "/" + ChineseString.desNumInSingle(_loc11_));
            }
            else
            {
               this.toLevel = _loc1_.preciousLevel;
               this.expLostValue = this.totalExpFromInheriter;
               this.totalExpCanGet = 0;
               this.ui.preciouseInfo.text = HeroPreciouseInheritConst.PRECIOUSE_INHERIT_0 + this.expLostValue;
               this.ui.line12.htmlText = StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_16,this.goldCost);
               this.ui.toLevelAfter.text = "Lv." + _loc1_.preciousLevel;
               this.ui.SkinableLabelProgressBar2.updateProgressByVal(_loc1_.preciousCurrentExp,_loc1_.preciousNextLevelExp,false);
               this.ui.SkinableLabelProgressBar2.titleString(ChineseString.desNumInSingle(_loc1_.preciousCurrentExp) + "/" + ChineseString.desNumInSingle(_loc1_.preciousNextLevelExp));
            }
         }
      }
      
      private function sendCommand(param1:Number, param2:Number, param3:int = 0) : void
      {
         var _loc5_:RequestInheritPreciouseADT = null;
         var _loc4_:HeroPreciouseInheritProxy = AppFacade.instance.retrieveProxy(HeroPreciouseInheritProxy.NAME) as HeroPreciouseInheritProxy;
         if(_loc4_)
         {
            _loc5_ = new RequestInheritPreciouseADT();
            _loc5_.from = this.leftSelectid;
            _loc5_.to = this.rightSelectid;
            _loc5_.type = this.radioSelected;
            _loc5_.inheritExp = param1;
            _loc5_.canInheritNum = MainData.getInstance().groupData.canPreciouseInheritHeroes.length;
            _loc5_.goldCost = this.goldCost;
            if(this.radioSelected == USE_ITEM)
            {
               _loc5_.itemGid = param3;
            }
            _loc4_.sendInheritToServer(_loc5_);
         }
      }
      
      private function onUIClose() : void
      {
         if(!this.disposed)
         {
            this.disposed = true;
            this.sendNotification(NoticeConst.CLOSE_PRECISOUE_INHERIT_WINDOW);
         }
      }
      
      private function onRadio1TurnOn(param1:Event) : void
      {
         this.radioSelected = USE_ITEM;
      }
      
      private function onRadio2TurnOn(param1:Event) : void
      {
         this.radioSelected = USE_GOLD;
      }
      
      private function onLeftListSelect() : void
      {
         if(MainData.getInstance().groupData.indexHeroByHtid(this.ui.leftList.selectItem.tid))
         {
            this.leftSelectid = MainData.getInstance().groupData.indexHeroByHtid(this.ui.leftList.selectItem.tid).hid;
            this.refreshLeftSelectedInfo();
            if(MainData.getInstance().groupData.indexHeroByid(this.rightSelectid))
            {
               this.refreshRightSelectedInfoNew();
            }
            else
            {
               this.emptyRightSelectHeroInfo();
            }
         }
      }
      
      private function onRightListSelect() : void
      {
         if(MainData.getInstance().groupData.indexHeroByHtid(this.ui.rightList.selectItem.tid))
         {
            this.rightSelectid = MainData.getInstance().groupData.indexHeroByHtid(this.ui.rightList.selectItem.tid).hid;
            this.refreshRightSelectedInfoNew();
         }
      }
      
      private function onClickInheritButton(param1:MouseEvent) : void
      {
         var rightHerodata:HeroDetailData = null;
         var leftHerodata:HeroDetailData = null;
         var itemGid:int = 0;
         var askString:String = null;
         var e:MouseEvent = param1;
         e.stopImmediatePropagation();
         if(this.rightSelectid != this.leftSelectid && this.leftSelectid != 0 && this.rightSelectid != 0)
         {
            rightHerodata = MainData.getInstance().groupData.indexHeroByid(this.rightSelectid);
            leftHerodata = MainData.getInstance().groupData.indexHeroByid(this.leftSelectid);
            if(Boolean(leftHerodata) && leftHerodata.totalPreciouseExp == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_18,
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            if(leftHerodata.totalPreciouseExp <= rightHerodata.totalPreciouseExp)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_25,
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            if(this.totalExpCanGet == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_19,
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            itemGid = MainData.getInstance().bagData.userBag.getItemGridByTempID(TEMPLETE_ID);
            if(this.radioSelected == USE_ITEM)
            {
               if(itemGid == -1 || MainData.getInstance().bagData.userBag.getGridByIndex(itemGid).item_num < 1)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_20,
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
                  return;
               }
            }
            else if(MainData.getInstance().userData.gold_num < this.goldCost)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_21,
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            if(this.expWillLost)
            {
               askString = StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_11,this.expLostValue,this.totalExpCanGet,this.toLevel);
            }
            else
            {
               askString = StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_24,this.totalExpCanGet,this.toLevel);
            }
            PopUpCenter.confirmWin(askString,function():void
            {
               sendCommand(totalExpCanGet,expLostValue,itemGid);
            },null,0,true);
         }
         else
         {
            if(this.leftSelectid == 0 || this.rightSelectid == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_22,
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":HeroPreciouseInheritConst.PRECIOUSE_INHERIT_23,
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
      }
      
      private function onClickDetailInfoButton(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         PopUpCenter.addPopUp(HeroPreciouseInheritInfoWindow.NAME,new HeroPreciouseInheritInfoWindow(),true,true);
      }
      
      private function get ui() : HeroPreciouseInheriteUI
      {
         return this.getViewComponent() as HeroPreciouseInheriteUI;
      }
   }
}

