package game.modules.groupwar.waroperation.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import game.data.PirateMediator;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.model.ServiceProxy;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WarOperationMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "game.modules.groupwar.waroperation.view.WarOperationMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _timer:Timer;
      
      public function WarOperationMediator(param1:WarOperationComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.comp.portalsA.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.portalsB.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.portalsA.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.portalsA.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.portalsB.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.portalsB.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         this.comp.roleLayer.addEventListener(Event.ENTER_FRAME,this._enterFrameHandler);
         Core.stg.addEventListener(Event.ACTIVATE,this._swfGetFocus);
         Core.stg.addEventListener(Event.DEACTIVATE,this._swfLosesFocus);
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         this._killEventListener();
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GROUP_WAR_AOTU,NoticeConst.GROUP_WAR_AOTU_PORTAL,NoticeConst.GROUP_WAR_OUT_CD,NoticeConst.GROUP_WAR_END,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.GROUP_WAR_AOTU:
               this._dataProxy.fightVO.auto = false;
               if(this._noteBody)
               {
                  this._dataProxy.fightVO.oldPortalsState = this._dataProxy.fightVO.nowPortalsState;
                  this._dataProxy.setNowPortalsState(GL.AUTO_STATE);
                  if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Formation))
                  {
                     sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Close));
                  }
               }
               else
               {
                  this._dataProxy.setNowPortalsState(this._dataProxy.fightVO.oldPortalsState);
               }
               this._dataProxy.fightVO.auto = Boolean(this._noteBody);
               break;
            case NoticeConst.GROUP_WAR_AOTU_PORTAL:
               _loc2_ = this._getTransferData(int(this._noteBody));
               this._serviceProxy.join(_loc2_[0],_loc2_[1],_loc2_[2]);
               break;
            case NoticeConst.GROUP_WAR_OUT_CD:
               this._setTimer();
               this._dataProxy.fightVO.outCD[0] = TimeManager.getInstance().getTime();
               this._dataProxy.fightVO.outCD[1] = this._noteBody[2];
               if(this._dataProxy.fightVO.outCD[1] - this._dataProxy.fightVO.outCD[0] > 1500)
               {
                  this.comp.addArrowAndCD(this.comp.topLayer,this._noteBody[0],this._noteBody[1]);
               }
               break;
            case NoticeConst.GROUP_WAR_END:
               this._killEventListener();
               this.comp.removeAllRole();
               break;
            case NoticeConst.STAGE_RESIZE:
               this.comp.x = 0;
               this.comp.y = 0;
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Point = null;
         var _loc5_:String = "";
         switch(param1.type)
         {
            case MouseEvent.CLICK:
               if((param1.target as DisplayObject).parent.name.indexOf(WarOperationComp.PORTALS_PREFIX) != -1 && this._dataProxy.fightVO.nowPortalsState != null)
               {
                  if(this._dataProxy.fightVO.nowPortalsState == "")
                  {
                     sendNotification(NoticeConst.GROUP_WAR_PORTAL_STATE,null);
                     _loc2_ = param1.target as MovieClip;
                     _loc6_ = _loc2_.localToGlobal(new Point(0,0));
                     this._serviceProxy.join(this._getTransferID(_loc2_),_loc6_.x,_loc6_.y);
                     this._dataProxy.fightVO.serverRespondTime = TimeManager.getInstance().getTime() + 5000;
                  }
                  else
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":this._dataProxy.fightVO.nowPortalsState,
                        "textFormat":TextFormatLib.format_0x00FF00_14px,
                        "runTime":0.5,
                        "delay":3,
                        "queue":true,
                        "offsetY":-5
                     });
                  }
               }
               break;
            case MouseEvent.MOUSE_DOWN:
               _loc3_ = Core.baseStgW - Core.stgW;
               _loc4_ = Core.baseStgH - Core.stgH;
               if(_loc3_ != 0 && _loc4_ != 0)
               {
                  this.comp.startDrag(false,new Rectangle(-_loc3_,-_loc4_,_loc3_,_loc4_));
               }
               break;
            case MouseEvent.MOUSE_UP:
               this.comp.stopDrag();
               break;
            case MouseEvent.MOUSE_OVER:
               if((param1.target as DisplayObject).parent.name.indexOf(WarOperationComp.PORTALS_PREFIX) != -1)
               {
                  _loc2_ = param1.target as MovieClip;
                  _loc5_ = StringUtil.substitute(Globalization.getString(GL.PORTALS_WAIT_NUM),this._dataProxy.fightVO.transfer[this._getTransferID(_loc2_)]);
                  this.comp.portalsTip(_loc5_,_loc2_);
               }
               break;
            case MouseEvent.MOUSE_OUT:
               this.comp.portalsTip();
         }
      }
      
      private function _getTransferID(param1:DisplayObject) : int
      {
         var _loc2_:int = 0;
         if(int(param1.parent.name.replace(WarOperationComp.PORTALS_PREFIX,"")) == 1)
         {
            _loc2_ = this._dataProxy.fightVO.roadsNum;
         }
         return int(_loc2_ + param1.parent.getChildIndex(param1));
      }
      
      private function _getTransferData(param1:int) : Array
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:Array = null;
         if(this._dataProxy.fightVO.isAttack)
         {
            _loc2_ = this.comp.portalsA;
            _loc3_ = this._dataProxy.fightVO.transfer.slice(0,this._dataProxy.fightVO.roadsNum);
         }
         else
         {
            _loc2_ = this.comp.portalsB;
            _loc3_ = this._dataProxy.fightVO.transfer.slice(this._dataProxy.fightVO.roadsNum - 1,this._dataProxy.fightVO.transfer.length);
            _loc4_ = this._dataProxy.fightVO.roadsNum;
         }
         var _loc6_:Array = [];
         var _loc7_:* = int(this._dataProxy.fightVO.roadsNum - 1);
         while(_loc7_ > -1)
         {
            if(_loc2_.getChildAt(_loc7_).visible)
            {
               _loc6_[_loc6_.length] = _loc7_;
            }
            else
            {
               _loc3_.splice(_loc7_,1);
            }
            _loc7_--;
         }
         switch(param1)
         {
            case 1:
               _loc5_ = int(_loc6_[Math.floor(Math.random() * _loc6_.length)]);
               break;
            case 2:
               _loc9_ = _loc3_.concat();
               _loc9_.sort(Array.NUMERIC);
               _loc5_ = _loc3_.indexOf(int(_loc9_.shift()));
         }
         _loc4_ += _loc5_;
         var _loc8_:Point = _loc2_.getChildAt(_loc5_).localToGlobal(new Point(0,0));
         return [_loc4_,_loc8_.x,_loc8_.y];
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = NaN;
         if(this._dataProxy.fightVO.outCD[1])
         {
            _loc2_ = TimeManager.getInstance().getTime();
            this.comp.freshenTime(_loc2_,this._dataProxy.fightVO.outCD[0],this._dataProxy.fightVO.outCD[1],true);
            if(this._dataProxy.fightVO.outCD[1] < _loc2_)
            {
               this._dataProxy.fightVO.outCD[1] = 0;
            }
         }
         if(Boolean(this._dataProxy.fightVO.serverRespondTime) && TimeManager.getInstance().getTime() > this._dataProxy.fightVO.serverRespondTime)
         {
            this._dataProxy.fightVO.serverRespondTime = 0;
            this._dataProxy.fightVO.nowPortalsState = "";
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
      
      private function _enterFrameHandler(param1:Event) : void
      {
         this.comp.roleWalk(this._dataProxy.fightVO.roleAll,this._dataProxy.fightVO.transferWalk);
      }
      
      private function _swfGetFocus(param1:Event) : void
      {
         trace("swfGetFocus");
         this._dataProxy.fightVO.correct = true;
      }
      
      private function _swfLosesFocus(param1:Event) : void
      {
         this._dataProxy.fightVO.correct = false;
         trace("swfLosesFocus");
      }
      
      private function _killEventListener() : void
      {
         this.comp.portalsA.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.portalsB.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.portalsA.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.portalsA.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.portalsB.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.portalsB.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         this.comp.roleLayer.removeEventListener(Event.ENTER_FRAME,this._enterFrameHandler);
         Core.stg.removeEventListener(Event.ACTIVATE,this._swfGetFocus);
         Core.stg.removeEventListener(Event.DEACTIVATE,this._swfLosesFocus);
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      public function get comp() : WarOperationComp
      {
         return viewComponent as WarOperationComp;
      }
   }
}

