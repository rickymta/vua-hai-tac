package copyHookOn.mediator
{
   import copyHookOn.command.CopyOnHookCommand;
   import copyHookOn.event.OnHookEvent;
   import copyHookOn.view.CopyOnHookWindow;
   import copyHookOn.view.StartWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.onhook.data.ArmyData;
   import game.modules.onhook.proxy.CopyOnHookProxy;
   import game.modules.task.model.TaskTools;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CopyOnHookMediator extends PirateMediator
   {
      
      public static const NAME:String = "CopyHookOnMediator";
      
      private var _copyHookOnWindow:CopyOnHookWindow;
      
      private var _startWindow:StartWindow;
      
      private var _copyId:int = 0;
      
      private var _defaultArmyId:int = 0;
      
      private var _defaultCount:int = 1;
      
      private var _taskArmyArr:Array;
      
      private var _selectArmyId:int = -1;
      
      private var _selectAttackNum:int;
      
      public function CopyOnHookMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._copyHookOnWindow = param1 as CopyOnHookWindow;
         this._copyHookOnWindow.showHander = this.showHandler;
         this._copyHookOnWindow.addEventListener(OnHookEvent.SELECT_ARMY,this.selectArmyHandler);
         this._copyHookOnWindow.addEventListener(OnHookEvent.CONTINUE_ATTACK,this.continueAttackHandler);
         this._startWindow = this._copyHookOnWindow.startWindow;
         this._startWindow.addEventListener(OnHookEvent.START_ATTACK,this.startAttackHandler);
         this._startWindow.addEventListener(OnHookEvent.ITEM_SELECT,this.comboBoxSelHandler);
         this._copyHookOnWindow.copyOnHookUI.changeCopyFun = this.changeCopyHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._copyId = param1.copyId as int;
         this._taskArmyArr = TaskTools.copyArmyTask(this._copyId);
         this._taskArmyArr.sortOn("armyId");
         if(param1.armyId > 0)
         {
            this._defaultArmyId = param1.armyId as int;
            this._defaultCount = param1.count as int;
         }
         else if(this._taskArmyArr.length != 0)
         {
            this._defaultArmyId = this._taskArmyArr[0].armyId;
            this._defaultCount = this._taskArmyArr[0].surplusCount;
         }
         else
         {
            this._defaultArmyId = 0;
            this._defaultCount = 1;
         }
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_ENTER_COPY_HOOKON,[this._copyId]);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function changeCopyHandler(param1:int) : void
      {
         this._copyId = param1;
         this._taskArmyArr = TaskTools.copyArmyTask(this._copyId);
         this._taskArmyArr.sortOn("armyId");
         if(this._taskArmyArr.length != 0)
         {
            this._defaultArmyId = this._taskArmyArr[0].armyId;
            this._defaultCount = this._taskArmyArr[0].surplusCount;
         }
         else
         {
            this._defaultArmyId = 0;
            this._defaultCount = 1;
         }
         sendNotification(NoticeConst.CS_ENTER_COPY_HOOKON,[this._copyId]);
      }
      
      private function selectArmyHandler(param1:OnHookEvent) : void
      {
         var _loc2_:ArmyData = this.getSelArmyInfo(param1.id);
         if(_loc2_ != null)
         {
            this._copyHookOnWindow.setSelArmyAward(_loc2_);
         }
      }
      
      private function getSelArmyInfo(param1:int) : ArmyData
      {
         var _loc4_:ArmyData = null;
         var _loc5_:int = 0;
         var _loc2_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         var _loc3_:Array = _loc2_.getCanOnHookArmys(this._copyId);
         if(param1 != -1)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if((Boolean(_loc4_)) && _loc4_.armyId == param1)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
         }
         return null;
      }
      
      private function continueAttackHandler(param1:OnHookEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Number = 0;
         this._selectArmyId = param1.id;
         var _loc2_:int = 1;
         for each(_loc3_ in this._taskArmyArr)
         {
            if(_loc3_.armyId == this._selectArmyId)
            {
               _loc2_ = int(_loc3_.surplusCount);
               break;
            }
         }
         _loc4_ = Number(MainData.getInstance().userData.cur_execution);
         _loc2_ = _loc4_ >= _loc2_ ? _loc2_ : _loc4_;
         var _loc5_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         _loc5_.selArmyId = param1.id;
         PopUpCenter.addPopUp(StartWindow.START_WIN_NAME,this._startWindow,true,true);
         MainData.getInstance().userData.bindSetter("cur_execution",this.changeCurExeHandler);
         this._startWindow.setStartAttackInfo(_loc5_.setAttackAimData(this._selectArmyId),0,_loc2_);
      }
      
      private function changeCurExeHandler(param1:Number) : void
      {
         var _loc2_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         this._startWindow.setStartAttackInfo(_loc2_.setAttackAimData(this._selectArmyId),1);
      }
      
      private function comboBoxSelHandler(param1:OnHookEvent) : void
      {
         var _loc2_:CopyOnHookProxy = null;
         if(param1.id == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.47"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            _loc2_ = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
            this._startWindow.setStartAttackInfo(_loc2_.setAttackAimData(this._selectArmyId),1);
         }
      }
      
      private function cancelAttackHandler(param1:OnHookEvent) : void
      {
         PopUpCenter.removePopUp(this._startWindow.name);
      }
      
      private function startAttackHandler(param1:OnHookEvent) : void
      {
         var _loc2_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         this._selectAttackNum = param1.id;
         sendNotification(NoticeConst.CS_START_ATTACK,[this._copyId,this._selectArmyId,this._selectAttackNum]);
      }
      
      private function startAttack() : void
      {
         // VHT patch: close the start and army windows before opening the attacking window. They used to
         // be closed afterwards, so any error while opening it (null defeatPlan) left all three stacked.
         this.doneHookOn();
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON_ATTACK,ModuleParams.act_Open,[this._selectArmyId,this._selectAttackNum,0,this._copyId,0],true));
      }
      
      private function doneHookOn() : void
      {
         PopUpCenter.removePopUp(this._startWindow.name);
         this._copyHookOnWindow.close();
         MainData.getInstance().userData.unBindSetter("cur_execution",this.changeCurExeHandler);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_ENTER_COPY_HOOKON,CopyOnHookCommand);
         facade.registerCommand(NoticeConst.CS_START_ATTACK,CopyOnHookCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_ENTER_COPY_HOOKON);
         facade.removeCommand(NoticeConst.CS_START_ATTACK);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_COPY_HOOKON:
               this._copyHookOnWindow.setOnHookInfo(_loc2_.getCanOnHookArmys(this._copyId),_loc2_.isOnHookAll,this._defaultArmyId);
               break;
            case NoticeConst.SC_START_ATTACK:
               this.startAttack();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_START_ATTACK,NoticeConst.SC_ENTER_COPY_HOOKON];
      }
   }
}

