package train.map.player
{
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import train.com.extra.MapUtil;
   import train.com.extra.SceneTools;
   import train.com.extra.moveUtils.MoveMax;
   import train.map.astarHelp.Node;
   import train.map.avatar.ActionType;
   import train.map.avatar.PartType;
   
   public class OthRole extends HeroRole
   {
      
      public function OthRole()
      {
         super();
      }
      
      override public function initRole(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = -1, param6:int = -1) : void
      {
         super.initRole(param1,param2,param3,param4,param5,param6);
      }
      
      override public function mouseClickHandler() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TOWN_CLICKPLAYER,this.info.uid);
      }
      
      override public function groupGoTo(param1:int, param2:int) : void
      {
         this.path.push(new Node(param1,param2));
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      override public function set inView(param1:Boolean) : void
      {
         super.inView = param1;
         this.body.inView = param1;
      }
      
      override public function setAction(param1:int, param2:Boolean = true) : void
      {
         if(this.body.action != param1 && param1 == 0)
         {
            1 + 1;
         }
         super.setAction(param1,param2);
      }
      
      override public function goTo(param1:int, param2:int) : void
      {
         if(this.tx == param1 && this.ty == param2)
         {
            return;
         }
         this.path.push(new Node(param1,param2));
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      override protected function walk() : void
      {
         if(!this.path.length)
         {
            if(this.surPlaceTime == 0)
            {
               stopWalk();
            }
            else
            {
               setTimeout(stopWalk,this.surPlaceTime);
            }
            return;
         }
         var _loc1_:Node = this.path.shift();
         var _loc2_:int = this.getDir(_loc1_.x,_loc1_.y);
         this.setActionAndDir(ActionType.move,_loc2_);
         var _loc3_:int = SceneTools.getMoveTime(_loc1_.x - this.tx,_loc1_.y - this.ty,this.moveSpeed);
         this.resetTilePos(_loc1_.x,_loc1_.y);
         var _loc4_:Point = MapUtil.os_tileToAbs(_loc1_.x,_loc1_.y,moveHelpPoint);
         MoveMax.to(this,_loc3_,_loc4_.x,_loc4_.y,null,this.walk);
      }
      
      override public function get surPlaceTime() : int
      {
         return 0;
      }
      
      override public function setAvatar(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = 0) : void
      {
         super.setAvatar(param1,param2,param3,param4,param5);
         if((param1 == PartType.horseHead || param1 == PartType.horseBody) && param2 > 0)
         {
            body.updateActionOnComplete = true;
         }
      }
   }
}

