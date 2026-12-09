package train.map.player
{
   import flash.geom.Point;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import train.SceneVars;
   import train.com.extra.SceneTools;
   import train.com.extra.moveUtils.MoveMax;
   import train.map.astarHelp.Node;
   import train.map.avatar.ActionType;
   
   public class MyPetRole extends PetRole
   {
      
      public var followMinLen:int;
      
      public var followMaxLen:int;
      
      public function MyPetRole()
      {
         super();
         this.showInx = 12;
      }
      
      override public function dispose() : void
      {
         SceneVars.mypetId = "";
         super.dispose();
      }
      
      override public function goTo(param1:int, param2:int) : void
      {
         if(param1 == this.tx && param2 == this.ty)
         {
            return;
         }
         if(!SceneVars.scene.astarTools.findPath(this.tx,this.ty,param1,param2))
         {
            return;
         }
         this.path = SceneVars.scene.astarTools.Path;
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      override public function onTargetMove() : void
      {
         var _loc1_:Node = this.walkEndNode;
         if(!this.moving && SceneTools.chkPathDistance(this.tx,this.ty,this.followTarget.tx,this.followTarget.ty,this.followMaxLen))
         {
            return;
         }
         if(SceneTools.chkPathDistance(_loc1_.x,_loc1_.y,this.followTarget.tx,this.followTarget.ty,this.followMinLen))
         {
            return;
         }
         this.goTo(this.followTarget.tx,this.followTarget.ty);
      }
      
      override public function get walkEndNode() : Node
      {
         if(this.path.length)
         {
            return this.path[this.path.length - 1];
         }
         return new Node(tx,ty);
      }
      
      override protected function walk() : void
      {
         if(!this.path.length)
         {
            this.stopWalk();
            return;
         }
         var _loc1_:Node = this.path.shift();
         var _loc2_:int = this.getDir(_loc1_.x,_loc1_.y);
         this.setActionAndDir(ActionType.move,_loc2_);
         var _loc3_:int = SceneTools.getMoveTime(_loc1_.x - this.tx,_loc1_.y - this.ty,this.moveSpeed);
         this.sendWalk(_loc1_.x,_loc1_.y);
         this.resetTilePos(_loc1_.x,_loc1_.y);
         var _loc4_:Point = SceneVars.scene.tileToAbs(_loc1_.x,_loc1_.y);
         MoveMax.to(this,_loc3_,_loc4_.x,_loc4_.y,null,this.check);
      }
      
      private function check() : void
      {
         if(Boolean(this.followTarget) && SceneTools.chkPathDistance(this.tx,this.ty,followTarget.tx,followTarget.ty,this.followMinLen))
         {
            this.path.length = 0;
         }
         this.walk();
      }
      
      override public function set moveSpeed(param1:int) : void
      {
         super.moveSpeed = param1;
      }
      
      private function sendWalk(param1:int, param2:int) : void
      {
         var _loc3_:Array = [];
         _loc3_.push(this.tx << 16 | this.ty);
         _loc3_.push(param1 << 16 | param2);
         var _loc4_:Object = {};
         _loc4_.pid = this.info.uid;
         _loc4_.arr = _loc3_;
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_PETMOVE,_loc4_);
      }
   }
}

