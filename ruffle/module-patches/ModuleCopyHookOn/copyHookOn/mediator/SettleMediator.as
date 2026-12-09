package copyHookOn.mediator
{
   import copyHookOn.event.SettlementEvent;
   import copyHookOn.view.SettleWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.onhook.data.ArmyData;
   import game.modules.onhook.proxy.CopyOnHookProxy;
   
   public class SettleMediator extends PirateMediator
   {
      
      public static const NAME:String = "SettleMediator";
      
      private var _settleWindow:SettleWindow;
      
      private var _type:int = 0;
      
      private var _offLineTimes:int = 0;
      
      private var _num:int;
      
      public function SettleMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._settleWindow = param1 as SettleWindow;
         this._settleWindow.showHander = this.showHandler;
         this._settleWindow.addEventListener(SettlementEvent.SETTLE_CONFIRM,this.settleHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         this._type = param1[0];
         this._offLineTimes = param1[1];
         this._num = param1[2];
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.setSettlementInfo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().ownFormationsData];
      }
      
      private function setSettlementInfo() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:CopyOnHookProxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
         var _loc2_:ArmyData = _loc1_.setAttackAimData(_loc1_.selArmyId);
         // VHT patch: defeatPlan is null for armies without prize type 2 (null.split() threw, so
         // AttackMediator.doneOnHook never closed the attacking window).
         var _loc3_:Array = _loc2_.defeatPlan != null ? _loc2_.defeatPlan.split("/") : [];
         if(_loc3_.length >= 2)
         {
            _loc4_ = int(_loc3_[0]);
            _loc5_ = int(_loc3_[1]);
            _loc4_ = Math.min(_loc4_ + this._num,_loc5_);
            _loc2_.defeatPlan = _loc4_ + "/" + _loc5_;
         }
         this._settleWindow.setAttackedArmyInfo(_loc2_);
         this._settleWindow.setSettleInfo(_loc1_.setSettleData(this._type));
      }
      
      private function settleHandler(param1:SettlementEvent) : void
      {
         this._settleWindow.close();
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}

