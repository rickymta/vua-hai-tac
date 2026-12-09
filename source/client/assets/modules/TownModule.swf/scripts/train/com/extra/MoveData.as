package train.com.extra
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import train.SceneVars;
   import train.map.astarHelp.Node;
   import train.map.player.BaseRole;
   
   public class MoveData
   {
      
      public static var walkLen:int = 3;
      
      public var pendingPath:Array = [];
      
      public var walkPath:Array = [];
      
      public var callFun_CanTest:Function;
      
      public var callFun_Arrive:Function;
      
      private var _owner:BaseRole;
      
      public function MoveData(param1:BaseRole)
      {
         super();
         this._owner = param1;
      }
      
      public function dispose() : void
      {
         this._owner = null;
         this.clear();
      }
      
      public function getLongNode(param1:int, param2:int, param3:int, param4:int, param5:int = 3) : Node
      {
         var _loc7_:Node = null;
         var _loc8_:Node = null;
         var _loc6_:int = 0;
         while(_loc6_ < param5)
         {
            param1 += param3;
            param2 += param4;
            if(!(SceneVars.scene.grid.checkNode(param1,param2) && SceneVars.scene.grid.getNode(param1,param2).walkable))
            {
               break;
            }
            _loc7_ = SceneVars.scene.grid.getNode(param1,param2);
            _loc6_++;
         }
         return _loc7_;
      }
      
      public function callArrive(param1:Boolean) : void
      {
         if(this.callFun_Arrive != null)
         {
            this.callFun_Arrive(param1);
         }
      }
      
      public function clearPath() : void
      {
         this.pendingPath.length = 0;
         this.walkPath.length = 0;
      }
      
      public function clearCall() : void
      {
         this.callFun_CanTest = null;
         this.callFun_Arrive = null;
      }
      
      public function clear() : void
      {
         this.clearPath();
         this.clearCall();
      }
      
      public function startTryCan() : Boolean
      {
         if(this.callFun_CanTest == null)
         {
            return false;
         }
         var _loc1_:Boolean = this.callFun_CanTest(this._owner.tx,this._owner.ty);
         if(_loc1_)
         {
            this.callFun_Arrive(false);
         }
         return _loc1_;
      }
      
      public function parsePath() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Node = null;
         var _loc5_:Node = null;
         if(this.walkPath.length < 2)
         {
            _loc1_ = this.walkPath.length == 0;
            _loc2_ = [];
            _loc3_ = 0;
            walkLen = _loc1_ ? 3 : 2;
            while(_loc3_ < walkLen && Boolean(this.pendingPath.length))
            {
               _loc4_ = this.pendingPath.shift();
               _loc2_.push(_loc4_.x << 16 | _loc4_.y);
               this.walkPath.push(_loc4_);
               if(this.callFun_CanTest != null && Boolean(this.callFun_CanTest(_loc4_.x,_loc4_.y)))
               {
                  this.pendingPath.length = 0;
               }
               _loc3_++;
            }
            if(_loc2_.length)
            {
               _loc5_ = !_loc1_ ? this.walkPath[0] : null;
               this.sendWalk(_loc2_,_loc5_);
            }
         }
      }
      
      private function sendWalk(param1:Array, param2:Node) : void
      {
         param2 && param1.unshift(param2.x << 16 | param2.y);
         param1.unshift(this._owner.tx << 16 | this._owner.ty);
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_MOVE,param1);
      }
   }
}

