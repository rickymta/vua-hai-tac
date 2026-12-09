package game.modules.newworldmine.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.MenuInfo;
   import game.modules.newworldmine.mvc.model.DataProxy;
   import game.modules.newworldmine.mvc.model.ServiceProxy;
   import game.modules.newworldmine.mvc.model.vo.MineVO;
   import game.modules.newworldmine.mvc.model.vo.ReportVO;
   import game.modules.newworldmine.mvc.view.components.NewWorldMineComp;
   import game.modules.newworldmine.mvc.view.components.ReportComp;
   import game.modules.newworldmine.mvc.view.utils.GL;
   import game.modules.newworldmine.mvc.view.utils.Texture;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.TitlePanel;
   import game.modules.world.view.tips.MobilityTipsWindow;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class NewWorldMineMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "game.modules.newworldmine.view.NewWorldMineMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _timer:Timer;
      
      public function NewWorldMineMediator(param1:NewWorldMineComp)
      {
         var viewComponent:NewWorldMineComp = param1;
         super(NAME,viewComponent);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._dataProxy.dataVO.pageMineNumMax = viewComponent.mineList.numChildren;
         viewComponent.hideMine();
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.NEW_WORLD_MINE_DATA_COMMON_READY);
         });
         this._serviceProxy.initData();
         this._setTimer();
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(TextEvent.LINK,this._linkHandler);
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.mineInfo.removeEventListener(TextEvent.LINK,this._linkHandler);
         this.comp.mineInfo.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.bgAndMines.removeEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.bgAndMines.removeEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         this.comp.mineList.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.mineList.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.topBTNS.removeEventListener(TitlePanel.event_clickGotoArea,this._goWordRes);
         this.comp.areaPage.removeEventListener(AreaPage.event_pageChange,this._pageChange);
         this._killTimer();
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.NEW_WORLD_MINE_DATA_READY,NoticeConst.NEW_WORLD_MINE_INOF,NoticeConst.NEW_WORLD_MINE_MY,NoticeConst.NEW_WORLD_MINE_NPC_ATTACK,NoticeConst.NEW_WORLD_MINE_REPORT,NoticeConst.NEW_WORLD_MINE_GIVEN_UP,NoticeConst.NEW_WORLD_MINE_DEFENCE_RESULT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.NEW_WORLD_MINE_DATA_READY:
               this.comp.addEventListener(TextEvent.LINK,this._linkHandler);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.mineInfo.addEventListener(TextEvent.LINK,this._linkHandler);
               this.comp.mineInfo.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.bgAndMines.addEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
               this.comp.bgAndMines.addEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
               this.comp.mineList.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
               this.comp.mineList.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
               this.comp.topBTNS.addEventListener(TitlePanel.event_clickGotoArea,this._goWordRes);
               this.comp.setAreaPage(StringUtil.substitute(this._dataProxy.dataVO.pageName,this._dataProxy.dataVO.nowInPageNum),this._dataProxy.dataVO.nowInPageNum,this._dataProxy.dataVO.pageNum);
               this.comp.areaPage.addEventListener(AreaPage.event_pageChange,this._pageChange);
               this.comp.report.setBatchReport(this._dataProxy.dataVO.reports);
               sendNotification(NoticeConst.NEW_WORLD_MINE_OCCUPATION_TIMES_REMAINING,this._dataProxy.dataVO.myOccupationTimesRemaining);
               sendNotification(NoticeConst.NEW_WORLD_MINE_PLUNDER_TIMES_REMAINING,this._dataProxy.dataVO.myPlunderTimesRemaining);
               break;
            case NoticeConst.NEW_WORLD_MINE_INOF:
               if(this._noteBody == null)
               {
                  this.comp.setMinesList(this._dataProxy.dataVO.pageMines);
               }
               else
               {
                  this.comp.setMine(int(this._noteBody),this._dataProxy.dataVO.pageMines[int(this._noteBody)]);
               }
               break;
            case NoticeConst.NEW_WORLD_MINE_MY:
               this.comp.myMine.setIconOutput(this._noteBody[0],this._noteBody[1]);
               break;
            case NoticeConst.NEW_WORLD_MINE_NPC_ATTACK:
               this.comp.report.setNpcAttack(this._noteBody as Array);
               this.comp.report.attackNow.enabled = Boolean(this._dataProxy.dataVO.npcAttackNowCD[1] == 0);
               break;
            case NoticeConst.NEW_WORLD_MINE_REPORT:
               this.comp.report.setReport(this._noteBody as ReportVO);
               break;
            case NoticeConst.NEW_WORLD_MINE_GIVEN_UP:
               this.comp.myMine.reset();
               this.comp.report.resetNpcAttack();
               this.comp.mineInfo.close();
               break;
            case NoticeConst.NEW_WORLD_MINE_DEFENCE_RESULT:
               if(!(this._noteBody as ReportVO).result)
               {
                  if((this._noteBody as ReportVO).attackerID == 1)
                  {
                     this.comp.playOnce(Texture.DEFENCE_SUCCESS);
                  }
               }
               else
               {
                  if((this._noteBody as ReportVO).attackerID == 1)
                  {
                     this.comp.playOnce(Texture.DEFENCE_FAIL);
                  }
                  this.comp.myMine.reset();
                  this.comp.report.resetNpcAttack();
               }
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:DisplayObject = null;
         var tip:String = null;
         var mineVO:MineVO = null;
         var event:MouseEvent = param1;
         if(event.target is DisplayObject)
         {
            btn = event.target as DisplayObject;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  if(this._dataProxy.dataVO.linkViewUser)
                  {
                     MenuInfo.show(this.comp.mouseX,this.comp.mouseY,this._dataProxy.dataVO.linkViewUser[0],[1,2,3,4],this._dataProxy.dataVO.linkViewUser[1]);
                     this._dataProxy.dataVO.linkViewUser = null;
                  }
                  else if(btn.parent == this.comp.mineList)
                  {
                     mineVO = this._dataProxy.attackMine(this.comp.mineList.getChildIndex(btn));
                     this.comp.setMineInfo(mineVO);
                     this._dataProxy.setOccupationCD(mineVO.occupationEndTime);
                     this._dataProxy.setProtectionCD(mineVO.protectionEndTime);
                  }
                  else
                  {
                     switch(btn.name)
                     {
                        case NewWorldMineComp.BTN_OCCUPATION:
                           tip = this._dataProxy.occupationCheck();
                           if(tip)
                           {
                              if(tip == GL.NOT_CAN_OCCUPATION_TIP_2)
                              {
                                 PopUpCenter.addPopUp(Guid.getUID(),new MobilityTipsWindow(),true,true);
                                 this.comp.mineInfo.close();
                              }
                              else if(tip == GL.NOT_CAN_OCCUPATION_TIP_4)
                              {
                                 sendNotification(NoticeConst.BLOOD_OVER);
                                 this.comp.mineInfo.close();
                              }
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":tip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._serviceProxy.attack();
                              this.comp.mineInfo.close();
                           }
                           break;
                        case NewWorldMineComp.BTN_PLUNDER:
                           tip = this._dataProxy.plunderCheck();
                           if(tip)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":tip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._serviceProxy.plunder();
                           }
                           break;
                        case NewWorldMineComp.BTN_GIVE_UP:
                           PopUpCenter.confirmWin(GL.GIVE_UP_CONFIRM,function():void
                           {
                              _serviceProxy.givenUp();
                           },null,0,true);
                           break;
                        case NewWorldMineComp.BTN_INFO_CLOSE:
                           this.comp.mineInfo.close();
                           break;
                        case NewWorldMineComp.BTN_SPREAD:
                           this.comp.myMine.narrowing(true);
                           break;
                        case NewWorldMineComp.BTN_FURL:
                           this.comp.myMine.narrowing(false);
                           break;
                        case NewWorldMineComp.BTN_NPC_ATTACK_NOW:
                           this._serviceProxy.npcAttackNow();
                     }
                  }
                  break;
               case MouseEvent.MOUSE_DOWN:
                  this.comp.drag();
                  break;
               case MouseEvent.MOUSE_UP:
                  this.comp.drag(false);
                  break;
               case MouseEvent.MOUSE_OVER:
                  this.comp.setMineTip(this._dataProxy.mineTip(this.comp.mineList.getChildIndex(btn)),btn.localToGlobal(new Point(0,0)));
                  break;
               case MouseEvent.MOUSE_OUT:
                  this._dataProxy.dataVO.occupationTipCD[1] = 0;
                  this.comp.setMineTip();
            }
         }
      }
      
      private function _linkHandler(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(TextStyle.CHAR_UNDERLINE);
         switch(_loc2_[0])
         {
            case NewWorldMineComp.EVENT_VIEW_GUILD:
               sendNotification(NoticeConst.CS_GUILD_GETGUILDINFOBYID,this._dataProxy.dataVO.nowViewMineGuildID);
               break;
            case NewWorldMineComp.EVENT_VIEW_USER_INFO:
               this._dataProxy.dataVO.linkViewUser = [this._dataProxy.dataVO.nowViewMineUID,this._dataProxy.dataVO.nowViewMineUName];
               break;
            case ReportComp.EVENT_VIEW_PLAYBACK:
               sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_[1]);
               break;
            case ReportComp.EVENT_VIEW_PLAYBACK_USER_INFO:
               this._dataProxy.dataVO.linkViewUser = [_loc2_[1],_loc2_[2]];
         }
      }
      
      private function _goWordRes(param1:Event) : void
      {
         sendNotification(NoticeConst.ENTER_WORLDRES,this._dataProxy.dataVO.portID);
      }
      
      private function _pageChange(param1:Event) : void
      {
         this._dataProxy.dataVO.nowInPageNum = this.comp.areaPage.curPage;
         this._serviceProxy.minesInfo();
         this.comp.setAreaPage(StringUtil.substitute(this._dataProxy.dataVO.pageName,this._dataProxy.dataVO.nowInPageNum));
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = NaN;
         if(this._dataProxy.dataVO.myMineOccupationCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.myMine.texts[1].text = TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.myMineOccupationCD[0],this._dataProxy.dataVO.myMineOccupationCD[1],true);
            if(this._dataProxy.dataVO.myMineOccupationCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.myMineOccupationCD[1] = 0;
               this.comp.myMine.texts[1].text = "";
            }
         }
         if(this._dataProxy.dataVO.myMineProtectionCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.myMine.texts[2].text = TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.myMineProtectionCD[0],this._dataProxy.dataVO.myMineProtectionCD[1],true);
            if(this._dataProxy.dataVO.myMineProtectionCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.myMineProtectionCD[1] = 0;
               this.comp.myMine.texts[2].text = "";
            }
         }
         if(this._dataProxy.dataVO.myPlunderFailCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.myMine.texts[3].text = TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.myPlunderFailCD[0],this._dataProxy.dataVO.myPlunderFailCD[1],true);
            if(this._dataProxy.dataVO.myPlunderFailCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.myPlunderFailCD[1] = 0;
               this.comp.myMine.texts[3].text = "";
            }
         }
         if(this._dataProxy.dataVO.nextNPCAttackCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.report.npcAttackCD.text = TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.nextNPCAttackCD[0],this._dataProxy.dataVO.nextNPCAttackCD[1],true);
            if(this._dataProxy.dataVO.nextNPCAttackCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.nextNPCAttackCD[1] = 0;
               this.comp.report.resetNpcAttack();
               this.comp.playOnce(Texture.NPC_ATTACK);
            }
         }
         if(this._dataProxy.dataVO.occupationTipCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.mineTip.setText(GL.OCCUPATION_CD + ":" + TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.occupationTipCD[0],this._dataProxy.dataVO.occupationTipCD[1],true));
            if(this._dataProxy.dataVO.occupationTipCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.occupationTipCD[1] = 0;
               this.comp.mineTip.setText("");
            }
         }
         if(Boolean(this._dataProxy.dataVO.occupationCD[1]) && this.comp.mineInfo.isShow)
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.mineInfo.setText(1,TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.occupationCD[0],this._dataProxy.dataVO.occupationCD[1],true));
            if(this._dataProxy.dataVO.occupationCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.occupationCD[1] = 0;
               this.comp.mineInfo.setText(1,"");
            }
         }
         if(Boolean(this._dataProxy.dataVO.protectionCD[1]) && this.comp.mineInfo.isShow)
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.mineInfo.setText(4,TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.protectionCD[0],this._dataProxy.dataVO.protectionCD[1],true));
            if(this._dataProxy.dataVO.protectionCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.protectionCD[1] = 0;
               this.comp.mineInfo.setText(4,"");
            }
         }
         if(this._dataProxy.dataVO.npcAttackNowCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            if(this._dataProxy.dataVO.npcAttackNowCD[1] < _loc2_)
            {
               this._dataProxy.dataVO.npcAttackNowCD[1] = 0;
               this.comp.report.attackNow.enabled = true;
            }
         }
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      public function get comp() : NewWorldMineComp
      {
         return viewComponent as NewWorldMineComp;
      }
   }
}

