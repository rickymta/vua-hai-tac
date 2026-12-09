package control.animationControler
{
   import control.IInterface.IWarAction;
   import control.IInterface.IWarActionRuner;
   import control.WarReuseAbleControler;
   import flash.events.Event;
   
   public class AbWarBattleActionRunner extends WarReuseAbleControler implements IWarActionRuner
   {
      
      protected var _actionList:Vector.<IWarAction>;
      
      protected var _actionHistory:Vector.<IWarAction>;
      
      private var _actionNumer:int;
      
      protected var counter:int;
      
      protected var _running:Boolean;
      
      private var _hasDispatched:Boolean;
      
      public function AbWarBattleActionRunner()
      {
         super();
         this._actionList = new Vector.<IWarAction>();
         this._actionHistory = new Vector.<IWarAction>();
      }
      
      public function pushOneCommand(param1:IWarAction) : void
      {
         this._actionList.push(param1);
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
      
      public function resume() : void
      {
      }
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(this._actionList.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this._actionList[_loc2_].dispose();
            _loc2_++;
         }
         this._actionList.length = 0;
         _loc1_ = int(this._actionHistory.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this._actionHistory[_loc2_].dispose();
            _loc2_++;
         }
         this._actionHistory.length = 0;
         super.clearAllEvent();
      }
      
      protected function handleOneActionEnd(param1:Event) : void
      {
      }
      
      protected function handlePreEnd(param1:Event) : void
      {
      }
      
      override public function reset() : void
      {
         super.reset();
         this._actionList = new Vector.<IWarAction>();
         this._actionHistory = new Vector.<IWarAction>();
         this.clearAllEvent();
      }
      
      protected function dispatchPreEndEvt() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.WAR_ANIMATION_ACTION_PREND));
      }
      
      protected function dispatchEndEvt() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.WAR_ANIMATION_ACTION_END));
      }
      
      protected function get actionList() : Vector.<IWarAction>
      {
         return this._actionList;
      }
      
      protected function get actionHistory() : Vector.<IWarAction>
      {
         return this._actionHistory;
      }
      
      public function get actionName() : String
      {
         return null;
      }
      
      public function get hasDispatched() : Boolean
      {
         return this._hasDispatched;
      }
      
      public function set hasDispatched(param1:Boolean) : void
      {
         this._hasDispatched = param1;
      }
   }
}

