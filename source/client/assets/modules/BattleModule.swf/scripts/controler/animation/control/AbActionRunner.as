package controler.animation.control
{
   import application.view.components.AlertInfo;
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import controler.animation.baseAction.IIgnorable;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.getQualifiedClassName;
   import mmo.ui.control.PopUpCenter;
   import sourceManager.SourceManager;
   
   public class AbActionRunner extends EventDispatcher implements IAction
   {
      
      protected static const STATE_PLAY:String = "playing";
      
      protected static const STATE_STOP:String = "stop";
      
      protected static const STATE_DISPOSED:String = "disposed";
      
      protected static const STATE_FREE:String = "free";
      
      protected var _actionList:Vector.<IAction>;
      
      protected var _actionHistory:Vector.<IAction>;
      
      protected var _dispatchType:uint;
      
      protected var _state:String;
      
      protected var _counter:uint;
      
      protected var _actionNumer:uint = 0;
      
      protected var _hasDispatched:Boolean;
      
      private var _autoDispose:Boolean;
      
      private var _isPreEnd:Boolean;
      
      private var _complete:Boolean;
      
      public var nickName:String = "";
      
      public function AbActionRunner()
      {
         super();
         this._actionList = new Vector.<IAction>();
         this._actionHistory = new Vector.<IAction>();
         this._state = STATE_FREE;
      }
      
      public function pushOneCommand(param1:IAction) : void
      {
         ++this._actionNumer;
         if(!param1)
         {
            PopUpCenter.addPopUp("alertInfo",new AlertInfo("null IAction "),true,true);
            throw new Error("null IAction ");
         }
         this._actionList.push(param1);
      }
      
      protected function traceActionList() : void
      {
         if(SourceManager.traceInfo)
         {
         }
      }
      
      protected function pushToHistoryList(param1:IAction) : void
      {
         if(param1 is IIgnorable)
         {
            SourceManager.instance.pushGabage(param1);
         }
         else
         {
            this._actionHistory.push(param1);
         }
      }
      
      protected function checkEnd() : void
      {
         if(this._counter >= this._actionHistory.length && this._actionList.length == 0)
         {
            this._state = STATE_FREE;
            this.dispatchCompleteEvet();
         }
      }
      
      protected function dispatchCompleteEvet() : void
      {
         if(!this._complete)
         {
            if(this.autoDispose)
            {
               this.dispose();
            }
            this._complete = true;
            this.dispatchEvent(new Event(EVENT_NAME.BASE_ACTION_END));
         }
      }
      
      protected function dispatchPreCompleteEvet() : void
      {
         if(!this._isPreEnd)
         {
            this.dispatchEvent(new Event(EVENT_NAME.BASE_ACTION_PRE_END));
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:uint = this._actionList.length;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this._actionList[_loc2_].dispose();
            _loc2_++;
         }
         this._actionList.length = 0;
         _loc1_ = this._actionHistory.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this._actionHistory[_loc2_].dispose();
            _loc2_++;
         }
         this._actionHistory.length = 0;
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      protected function set state(param1:String) : void
      {
         this._state = param1;
      }
      
      public function get actionName() : String
      {
         return getQualifiedClassName(this);
      }
      
      public function get counter() : uint
      {
         return this._counter;
      }
      
      public function get actionNumer() : uint
      {
         return this._actionNumer;
      }
      
      public function get hasDispatched() : Boolean
      {
         return this._isPreEnd;
      }
      
      public function set hasDispatched(param1:Boolean) : void
      {
         this._isPreEnd = param1;
      }
      
      public function get autoDispose() : Boolean
      {
         return this._autoDispose;
      }
      
      public function set autoDispose(param1:Boolean) : void
      {
         this._autoDispose = param1;
      }
      
      public function get dispatchType() : uint
      {
         return this._dispatchType;
      }
      
      public function set dispatchType(param1:uint) : void
      {
         this._dispatchType = param1;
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
   }
}

