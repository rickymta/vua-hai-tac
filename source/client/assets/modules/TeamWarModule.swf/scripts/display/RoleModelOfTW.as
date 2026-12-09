package display
{
   import display.grid.ParallelogramOfTW;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import modelOfTW.BuffModelOfTW;
   import modelOfTW.RoleBuffesOfTW;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class RoleModelOfTW
   {
      
      private var _name:String;
      
      private var _ui:RoleUI;
      
      private var _jobType:uint;
      
      private var _postion:ParallelogramOfTW;
      
      private var _hpCurrent:int;
      
      private var _hpMax:int;
      
      private var _rageCurrent:int;
      
      private var _rageMax:int;
      
      private var _id:int;
      
      private var _htid:uint;
      
      private var _buffList:Vector.<BuffModelOfTW>;
      
      private var _isAlive:Boolean;
      
      private var _buff:RoleBuffesOfTW;
      
      private var _index:int;
      
      private var _sideid:uint;
      
      private var _roleType:String = "A004";
      
      private var _sourceData:Object;
      
      private var _hasDisposed:Boolean;
      
      public function RoleModelOfTW()
      {
         super();
         this._buffList = new Vector.<BuffModelOfTW>();
      }
      
      public function setData(param1:Object, param2:uint) : void
      {
         this._sourceData = param1;
         this._name = this._sourceData.hid;
         this._id = this._sourceData.hid;
         this._htid = uint(HeroDataUtil.getModelStringID(uint(this._sourceData.htid),uint(this._sourceData.hid)));
         if(this._sourceData.hasOwnProperty("currHp"))
         {
            this._hpCurrent = this._sourceData.currHp;
         }
         else
         {
            this._hpCurrent = this._sourceData.maxHp;
         }
         this._hpMax = this._sourceData.maxHp;
         this._index = this._sourceData.position;
         this._sideid = param2;
         if(this._ui)
         {
            DisplayHelper.removeFromStage(this._ui);
            this._ui.dispose();
            this._ui = null;
         }
         this._ui = new RoleUI(param2,this._sourceData);
         this._roleType = this._ui.materialid;
         this._ui.addEventListener(MouseEvent.MOUSE_OVER,this.showTip);
         this.isAlive = true;
         this._hasDisposed = false;
      }
      
      public function refresh(param1:Object, param2:uint) : void
      {
         this._sourceData = param1;
         this._name = this._sourceData.hid;
         this._id = this._sourceData.hid;
         this._hpCurrent = this._sourceData.currHp;
         this._index = this._sourceData.position;
         this._sideid = param2;
         if(this._buff)
         {
            this._buff.removeAllBuff();
         }
         this._hasDisposed = false;
      }
      
      public function addBuff(param1:uint) : void
      {
         if(!this._buff)
         {
            this._buff = new RoleBuffesOfTW();
         }
         var _loc2_:BuffModelOfTW = this._buff.addBuff(param1);
         if(_loc2_.count == 1 && Boolean(this.ui))
         {
            this.ui.addBuffIcon(param1);
         }
      }
      
      public function removeBuff(param1:uint) : void
      {
         if(!this._buff)
         {
            this._buff = new RoleBuffesOfTW();
         }
         var _loc2_:BuffModelOfTW = this._buff.removeBuff(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.count <= 0) && Boolean(this.ui))
         {
            this.ui.removeBuffIcoon(param1);
         }
      }
      
      public function dispose() : void
      {
         this._postion && (this._postion = null);
         if(this._ui)
         {
            this._ui.removeEventListener(MouseEvent.MOUSE_OVER,this.showTip);
            this._ui.removeEventListener(MouseEvent.MOUSE_OUT,this.removeTip);
            DisplayHelper.removeFromStage(this._ui);
            this._ui.dispose();
            this._ui = null;
         }
         if(this._buff)
         {
            this._buff.removeAllBuff();
         }
         this._hasDisposed = true;
      }
      
      private function addBuffUI() : void
      {
      }
      
      private function removeBuffUI() : void
      {
      }
      
      protected function showTip(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this._ui.removeEventListener(MouseEvent.MOUSE_OVER,this.showTip);
         this._ui.addEventListener(MouseEvent.MOUSE_OUT,this.removeTip);
         this._ui.setToolTip("hp :" + this.hpCurrent.toString() + "\n " + Globalization.getString("battle.7") + ":" + this.rageCurrent,"centerTop");
      }
      
      protected function removeTip(param1:MouseEvent) : void
      {
         this._ui.removeEventListener(MouseEvent.MOUSE_OUT,this.removeTip);
         this._ui.addEventListener(MouseEvent.MOUSE_OVER,this.showTip);
      }
      
      public function get isAlive() : Boolean
      {
         return this._isAlive;
      }
      
      public function set isAlive(param1:Boolean) : void
      {
         this._isAlive = param1;
      }
      
      public function get buffList() : Vector.<BuffModelOfTW>
      {
         return this._buffList;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get rageMax() : int
      {
         return this._rageMax;
      }
      
      public function get rageCurrent() : int
      {
         return this._rageCurrent;
      }
      
      public function set rageCurrent(param1:int) : void
      {
         this._rageCurrent = param1;
      }
      
      public function get hpMax() : int
      {
         return this._hpMax;
      }
      
      public function get hpCurrent() : int
      {
         return this._hpCurrent;
      }
      
      public function set hpChange(param1:int) : void
      {
         this._hpCurrent -= param1;
         if(this._hpCurrent <= 0 && this.isAlive)
         {
            this.ui.stop();
            this.ui.removeAllBuff();
            this.isAlive = false;
         }
      }
      
      public function set rageCurrentChange(param1:int) : void
      {
         this._rageCurrent += param1;
      }
      
      public function get postion() : ParallelogramOfTW
      {
         return this._postion;
      }
      
      public function set postion(param1:ParallelogramOfTW) : void
      {
         this._postion = param1;
      }
      
      public function get ui() : RoleUI
      {
         return this._ui;
      }
      
      public function get jobType() : uint
      {
         return this._jobType;
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function get roleType() : String
      {
         return this._roleType;
      }
      
      public function set roleType(param1:String) : void
      {
         this._roleType = param1;
      }
      
      public function get sideid() : uint
      {
         return this._sideid;
      }
      
      public function get hasDisposed() : Boolean
      {
         return this._hasDisposed;
      }
   }
}

