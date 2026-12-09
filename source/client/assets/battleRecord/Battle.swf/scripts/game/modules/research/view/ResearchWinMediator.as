package game.modules.research.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.rooms.RoomsLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.window.VIPPopWindow;
   import mmo.utils.CountTimer;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ResearchWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "ResearchWinMediator";
      
      public static var itemTime:Number = 300;
      
      public static var isAutoUpLevel:Boolean = false;
      
      public var coolTime:Number;
      
      public var selectedBmp:UISkin;
      
      public var focusBmp:UISkin;
      
      public var selectData:Array;
      
      public var selectItem:UISprite;
      
      private var isforbid:Boolean = false;
      
      private var isOpenVip:Boolean;
      
      private var openVipLevel:int = 2;
      
      private var showBtnVipLevel:int = 0;
      
      public function ResearchWinMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         checkDataAvialable(function():void
         {
         });
         this.getView().showHander = this.show;
         this.getView().closeHander = this.closeEvent;
         this.getView().coolTime.addEventListener(CountTimer.EVENT_TIMER,this.coolTimeEvent);
         this.getView().coolTime.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.coolTimeEvent);
         this.getView().btnclear.addEventListener(MouseEvent.CLICK,this.clickClear);
         this.getView().btnupLevel.addEventListener(MouseEvent.CLICK,this.clickUpLevel);
         this.getView().btnOpenVip.addEventListener(MouseEvent.CLICK,this.clickOpenVip);
         this.selectedBmp = UIManager.getUISkin("selected_general");
         this.focusBmp = UIManager.getUISkin("focus_general");
         this.selectedBmp.setSize(183 + 8,74 + 8);
         this.focusBmp.setSize(183,74);
         this.selectedBmp.x = -4;
         this.selectedBmp.y = -4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.selectedBmp.dispose();
         this.focusBmp.dispose();
         this.selectItem = null;
      }
      
      private function clickOpenVip(param1:MouseEvent) : void
      {
         var _loc2_:VIPPopWindow = null;
         if(MainData.getInstance().userData.vip < this.openVipLevel)
         {
            _loc2_ = new VIPPopWindow(Globalization.getString("Gl.23"));
            PopUpCenter.addPopUp(Guid.getUID(),_loc2_,true,true);
         }
         else
         {
            this.openVip();
         }
      }
      
      private function updateOpenVipShow() : void
      {
         this.getView().btnOpenVip.visible = MainData.getInstance().userData.vip > this.showBtnVipLevel && !this.isOpenVip;
      }
      
      private function openVip() : void
      {
         var gold:int = 0;
         var msg:String = null;
         gold = int(XmlManager.vipConfing.elements().(@ResearchVipGold != 0)[0].@ResearchVipGold);
         msg = StringUtil.substitute(Globalization.getString("Gl.24"),gold);
         PopUpCenter.confirmWin(msg,function():void
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.25")});
               return;
            }
            sendNotification(NoticeConst.CS_SCITECH_OPENCREDITMODE);
         },null,0,true);
      }
      
      public function closeEvent() : void
      {
         this.nextGuide();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().shipData];
      }
      
      private function coolTimeCompleteEvent(param1:Event) : void
      {
         this.getView().btnclear.enabled = false;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SCITECH_CLEARCDTIMEBYGOLD,NoticeConst.SC_SCITECH_GETALLSCITECHLV,NoticeConst.SC_SCITECH_GETCDENDTIME,NoticeConst.SC_SCITECH_PLUSSCITECHLV,NoticeConst.SC_SCITECH_OPENCREDITMODE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ItemSprite = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SCITECH_CLEARCDTIMEBYGOLD:
               this.updateCoolTime(0,false);
               if(isAutoUpLevel)
               {
                  this.clickUpLevel(null);
               }
               this.refreshInfo();
               break;
            case NoticeConst.SC_SCITECH_GETALLSCITECHLV:
               this.updateList(_loc2_);
               this.refreshInfo();
               break;
            case NoticeConst.SC_SCITECH_GETCDENDTIME:
               this.isOpenVip = _loc2_.credit == 1;
               this.updateOpenVipShow();
               this.updateCoolTime(_loc2_.time,_loc2_.isforbid);
               this.refreshInfo();
               break;
            case NoticeConst.SC_SCITECH_PLUSSCITECHLV:
               isAutoUpLevel = false;
               _loc3_ = int(_loc2_);
               _loc4_ = 0;
               while(_loc4_ < this.getView().listPane.numChildren)
               {
                  _loc5_ = this.getView().listPane.getChildAt(_loc4_) as ItemSprite;
                  if(_loc5_)
                  {
                     if(_loc5_.getData().id == _loc3_)
                     {
                        _loc5_.getData().lv = _loc5_.getData().lv + 1;
                     }
                     _loc5_.update();
                  }
                  _loc4_++;
               }
               this.facade.sendNotification(NoticeConst.CS_SCITECH_GETCDENDTIME);
               this.refreshInfo();
               break;
            case NoticeConst.SC_SCITECH_OPENCREDITMODE:
               this.isOpenVip = true;
               this.updateOpenVipShow();
         }
      }
      
      private function updateCoolTime(param1:Number, param2:Boolean) : void
      {
         this.coolTime = param1;
         var _loc3_:Number = param1 - TimeManager.getInstance().getTime() / 1000;
         this.getView().coolTime.stop();
         this.isforbid = param2;
         if(_loc3_ > 0)
         {
            this.getView().btnclear.enabled = true;
            this.getView().coolTime.start(_loc3_);
         }
         else
         {
            param2 = false;
            this.getView().lblcooltime.contentColor = 65280;
            this.getView().lblcooltime.content = Globalization.getString("Gl.26");
            this.getView().btnclear.enabled = false;
         }
      }
      
      private function updateList(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:UISprite = null;
         var _loc5_:ItemSprite = null;
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
         this.selectedBmp.parent && this.selectedBmp.parent.removeChild(this.selectedBmp);
         while(this.getView().listPane.numChildren)
         {
            _loc4_ = this.getView().listPane.removeChildAt(0) as UISprite;
            _loc4_.dispose();
         }
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            _loc5_ = new ItemSprite();
            _loc5_.buttonMode = true;
            _loc5_.addEventListener(MouseEvent.CLICK,this.clickItem);
            _loc5_.btnUpLevel.addEventListener(MouseEvent.CLICK,this.clickUpLevel);
            _loc5_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            _loc5_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            _loc5_.x = _loc2_ % 3 * (183 + 11) + 5;
            _loc5_.y = int(_loc2_ / 3) * (74 + 7) + 5;
            _loc5_.setData(_loc3_);
            this.getView().listPane.addChild(_loc5_);
            _loc2_++;
         }
         if(this.getView().listPane.numChildren > 0)
         {
            this.getView().listPane.getChildAt(0).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         var _loc2_:ItemSprite = param1.currentTarget as ItemSprite;
         this.getView().listPane.addChild(this.focusBmp);
         this.focusBmp.x = _loc2_.x;
         this.focusBmp.y = _loc2_.y;
      }
      
      private function mouseOut(param1:Event) : void
      {
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
      }
      
      private function clickItem(param1:Event) : void
      {
         var _loc2_:ItemSprite = param1.currentTarget as ItemSprite;
         this.selectItem = _loc2_;
         _loc2_.addChild(this.selectedBmp);
      }
      
      private function clickUpLevel(param1:Event) : void
      {
         if(param1)
         {
            this.selectData = ItemSprite(DisplayObject(param1.currentTarget).parent.parent).getDatas();
         }
         isAutoUpLevel = false;
         if(!this.selectData)
         {
            return;
         }
         var _loc2_:Number = this.coolTime - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ < 0)
         {
            this.isforbid = false;
         }
         if(this.isforbid)
         {
            isAutoUpLevel = true;
            this.clickClear(null);
            return;
         }
         this.nextGuide();
         sendNotification(NoticeConst.CS_SCITECH_PLUSSCITECHLV,this.selectData);
      }
      
      private function clickClear(param1:Event) : void
      {
         var value:Number;
         var gold:int = 0;
         var okFun:Function = null;
         var event:Event = param1;
         okFun = function():void
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               isAutoUpLevel = false;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.214")});
               return;
            }
            sendNotification(NoticeConst.CS_SCITECH_CLEARCDTIMEBYGOLD);
         };
         if(event)
         {
            isAutoUpLevel = false;
         }
         value = this.coolTime - TimeManager.getInstance().getTime() / 1000;
         if(value <= 0)
         {
            isAutoUpLevel = false;
            return;
         }
         gold = Math.ceil(value / itemTime) >> 0;
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_StudyCD))
         {
            okFun();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Globalization.213"),gold),okFun,function():void
         {
            isAutoUpLevel = false;
         },0,true);
      }
      
      private function coolTimeEvent(param1:Event) : void
      {
         var _loc2_:String = this.getView().coolTime.nextTimeFormat;
         if(_loc2_ == "00:00:00")
         {
            this.isforbid = false;
            this.getView().lblcooltime.content = Globalization.getString("Gl.26");
            this.getView().lblcooltime.contentColor = 65280;
         }
         else
         {
            this.getView().lblcooltime.content = _loc2_;
            this.getView().lblcooltime.contentColor = this.isforbid ? 16711680 : 16774606;
         }
      }
      
      public function refreshInfo() : void
      {
         this.getView().lblExperience.content = MainData.getInstance().userData.experience_num.toString();
      }
      
      public function updateInfo(param1:Object) : void
      {
         var id:int = 0;
         var curLevel:int = 0;
         var nextLevel:int = 0;
         var dataXml:XML = null;
         var dataCostXml:XML = null;
         var imdid:int = 0;
         var c:Array = null;
         var str:String = null;
         var time:int = 0;
         var data:Object = param1;
         id = int(data.id);
         curLevel = int(data.lv);
         nextLevel = curLevel + 1;
         this.selectData = [id,curLevel];
         dataXml = XmlManager.sci_techConf.elements().(@id == id)[0] as XML;
         dataCostXml = XmlManager.costConf.elements().(@id == dataXml.@costid)[0] as XML;
         this.getView().lblname.text = dataXml.@name;
         this.getView().lbllevel.text = curLevel.toString();
         this.getView().btnupLevel.enabled = true;
         this.getView().upSprite.unSetToolTip();
         if(dataCostXml.hasOwnProperty("@data_" + nextLevel) && dataCostXml["@data_" + nextLevel] != "")
         {
            c = dataCostXml["@data_" + nextLevel].split(",");
            str = "";
            time = int(c[5]);
            if(int(c[1]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.215"),c[1]);
               if(MainData.getInstance().userData.belly_num < c[1])
               {
                  this.getView().btnupLevel.enabled = false;
               }
            }
            else if(int(c[2]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.216"),c[2]);
               if(MainData.getInstance().userData.experience_num < c[2])
               {
                  this.getView().btnupLevel.enabled = false;
               }
            }
            else if(int(c[3]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.217"),c[3]);
               if(MainData.getInstance().userData.food_num < c[3])
               {
                  this.getView().btnupLevel.enabled = false;
               }
            }
            else if(int(c[4]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.218"),c[4]);
               if(MainData.getInstance().userData.gold_num < c[4])
               {
                  this.getView().btnupLevel.enabled = false;
               }
            }
            if(!MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.STUDY_ROOM) || MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.STUDY_ROOM).level < c[0])
            {
               this.getView().upSprite.setToolTip(Globalization.getString("Gl.16"));
               this.getView().btnupLevel.enabled = false;
            }
            this.getView().lblConsumption.text = str;
            this.getView().lblLimit.text = StringUtil.substitute(Globalization.getString("Globalization.219"),c[0]);
            this.getView().lbluptime.content = CountTimer.formatTime(c[5],CountTimer.showType_hour_minutes_seconds);
         }
         else
         {
            this.getView().lblLimit.text = Globalization.getString("Globalization.244");
            this.getView().lblConsumption.text = "";
            this.getView().lbluptime.content = "00:00:00";
            this.getView().btnupLevel.enabled = false;
         }
         imdid = int(XmlManager.sci_techConf.elements().(@id == id)[0].@iconid);
         this.getView().bmp.setUrl(UrlManager.getTechIconUrl(imdid));
         this.getView().bmp.visible = true;
         this.getView().lblExperience.content = MainData.getInstance().userData.experience_num.toString();
         this.getView().lbldesc.text = dataXml.@desc;
      }
      
      private function clear() : void
      {
         var _loc1_:ItemSprite = null;
         this.selectedBmp.parent && this.selectedBmp.parent.removeChild(this.selectedBmp);
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
         while(this.getView().listPane.numChildren)
         {
            _loc1_ = this.getView().listPane.removeChildAt(0) as ItemSprite;
            _loc1_ && _loc1_.dispose();
         }
         this.selectData = null;
         this.selectItem = null;
         this.getView().bmp.visible = false;
         this.getView().lblname.text = "";
         this.getView().lbllevel.text = "";
         this.getView().lblLimit.text = "";
         this.getView().lblConsumption.text = "";
         this.getView().lblExperience.content = "";
         this.getView().lbldesc.text = "";
         this.getView().btnupLevel.enabled = false;
         this.getView().btnclear.enabled = false;
         this.getView().lblcooltime.content = "";
         this.getView().lbluptime.content = "00:00:00";
      }
      
      public function show(param1:Object) : void
      {
         this.getView().btnOpenVip.visible = false;
         isAutoUpLevel = false;
         this.clear();
         this.coolTime = 0;
         this.facade.sendNotification(NoticeConst.CS_SCITECH_GETALLSCITECHLV);
         this.facade.sendNotification(NoticeConst.CS_SCITECH_GETCDENDTIME);
         this.checkGuide();
      }
      
      public function checkGuide() : void
      {
         this.getView().hideGuide();
         GuideManager.getInstance().getRunningGuide(Step.STUDY,this.getView());
      }
      
      public function nextGuide() : void
      {
         GuideManager.getInstance().nextStep(Step.STUDY);
      }
      
      public function getView() : ResearchWin
      {
         return this.viewComponent as ResearchWin;
      }
   }
}

