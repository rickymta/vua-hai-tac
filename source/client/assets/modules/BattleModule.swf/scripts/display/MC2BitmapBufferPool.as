package display
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import sourceManager.SourceManager;
   
   public class MC2BitmapBufferPool extends EventDispatcher
   {
      
      private var _roleIdBuffer:Vector.<String>;
      
      private var _animationBuffer:Vector.<String>;
      
      private var _taskList:Vector.<String>;
      
      private var _stage:Sprite;
      
      private var _totalNum:uint;
      
      private var _startTime:Date;
      
      private var _endTime:Date;
      
      private const TAG_ATTACK:String = "attacks";
      
      private const TAG_SHAN:String = "jump";
      
      private const TAG_STAND:String = "stand";
      
      private const TAG_BEATTACK:String = "beAttack";
      
      private const TAG_BLOCK:String = "block";
      
      private const TAG_RAGE:String = "rageSkill";
      
      public var callBack:Function;
      
      public var percentCallBack:Function;
      
      public function MC2BitmapBufferPool()
      {
         super();
         this.reset();
      }
      
      public function reset() : void
      {
         this._roleIdBuffer = new Vector.<String>();
         this._taskList = new Vector.<String>();
         this._animationBuffer = new Vector.<String>();
      }
      
      public function push(param1:String) : void
      {
         this._roleIdBuffer.push(param1);
      }
      
      public function pushAnimation(param1:String) : void
      {
         this._animationBuffer.push(param1);
      }
      
      public function start(param1:Sprite) : void
      {
         this._totalNum = this._roleIdBuffer.length + this._animationBuffer.length;
         this._stage = param1;
         this.addRenderListener();
         SourceManager.instance.debug && (this._startTime = new Date());
      }
      
      public function stop() : void
      {
         this.removeRenderListener();
      }
      
      private function addRenderListener() : void
      {
         this._stage.addEventListener(Event.ENTER_FRAME,this.OnTask);
      }
      
      private function removeRenderListener() : void
      {
         this._stage.removeEventListener(Event.ENTER_FRAME,this.OnTask);
      }
      
      protected function OnTask(param1:Event = null) : void
      {
         var _loc2_:uint = 0;
         if(!this.isEnd)
         {
            if(this._taskList.length == 0)
            {
               this.refreshTaskList();
            }
            this.rendTask();
         }
         else
         {
            if(SourceManager.instance.debug)
            {
               this._endTime = new Date();
               _loc2_ = (this._endTime.seconds - this._startTime.seconds) * 1000 + (this._endTime.milliseconds - this._startTime.milliseconds);
            }
            if(this.callBack != null)
            {
               this.callBack();
               this.callBack = null;
            }
            if(this.percentCallBack != null)
            {
               this.percentCallBack = null;
            }
            this.removeRenderListener();
            this.dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      private function rendTask() : void
      {
         while(this._taskList.length > 0)
         {
            try
            {
               SourceManager.instance.getBitmapDataListADT(this._taskList[0]);
            }
            catch(e:*)
            {
               Config.clientDebug && PopUpCenter.alertWin("未加载到资源" + _taskList[0]);
            }
            finally
            {
               this._taskList.shift();
            }
         }
      }
      
      private function refreshTaskList() : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc1_:String = this._roleIdBuffer.shift();
         this._taskList.length != 0 && (this._taskList.length = 0);
         if(SourceManager.instance.hasDefine(SourceManager.instance.getRoleActionName(this.TAG_ATTACK,_loc1_)) && SourceManager.instance.hasDefine(SourceManager.instance.getRoleActionName(this.TAG_STAND,_loc1_)) && SourceManager.instance.hasDefine(SourceManager.instance.getRoleActionName(this.TAG_BEATTACK,_loc1_)) && SourceManager.instance.hasDefine(SourceManager.instance.getRoleActionName(this.TAG_BLOCK,_loc1_)))
         {
            this._taskList.push(SourceManager.instance.getRoleActionName(this.TAG_ATTACK,_loc1_));
            this._taskList.push(SourceManager.instance.getRoleActionName(this.TAG_STAND,_loc1_));
            this._taskList.push(SourceManager.instance.getRoleActionName(this.TAG_BEATTACK,_loc1_));
            this._taskList.push(SourceManager.instance.getRoleActionName(this.TAG_BLOCK,_loc1_));
            _loc3_ = SourceManager.instance.getRoleActionName(this.TAG_RAGE,_loc1_);
            if(_loc3_ != "")
            {
               this._taskList.push(_loc3_);
            }
            if(SourceManager.instance.hasDefine(SourceManager.instance.getRoleActionName(this.TAG_SHAN,_loc1_)))
            {
               this._taskList.push(SourceManager.instance.getRoleActionName(this.TAG_SHAN,_loc1_));
            }
         }
         else if(_loc1_ != null && _loc1_ != "")
         {
            Config.clientDebug && PopUpCenter.alertWin("未加载到资源" + _loc1_ + "::bug id : 2012-1-12 14:49:21");
            if(this._roleIdBuffer.length > 0)
            {
               this.refreshTaskList();
            }
         }
         if(Boolean(this._roleIdBuffer) && Boolean(this._roleIdBuffer.length == 0) && this._animationBuffer.length > 0)
         {
            _loc4_ = this._animationBuffer.shift();
            if(SourceManager.instance.hasDefine(_loc4_))
            {
               this._taskList.push(_loc4_);
            }
         }
         var _loc2_:int = (1 - (this._roleIdBuffer.length + this._animationBuffer.length) / this._totalNum) * 100;
         if(this.percentCallBack != null)
         {
            this.percentCallBack(_loc2_);
         }
      }
      
      private function get isEnd() : Boolean
      {
         if(this._taskList.length == 0 && this._roleIdBuffer.length == 0 && this._animationBuffer.length == 0)
         {
            return true;
         }
         return false;
      }
      
      public function dispose() : void
      {
         this._stage = null;
         this.callBack = null;
         this._roleIdBuffer = new Vector.<String>();
         this._taskList = new Vector.<String>();
         this._animationBuffer = new Vector.<String>();
      }
   }
}

