package MVC.view.component.challenge
{
   import MVC.model.ArenaMainDataProxy;
   import game.mvc.AppFacade;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import model.ArenaFighterModel;
   
   public class ChallengeHeroList extends UISprite
   {
      
      private var box:UIBox;
      
      private var data:Vector.<ArenaFighterModel>;
      
      private var uilist:Vector.<ArenaFighterUI>;
      
      public function ChallengeHeroList()
      {
         super();
         this.data = new Vector.<ArenaFighterModel>();
         this.uilist = new Vector.<ArenaFighterUI>();
         this.addUI();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_ != null)
         {
            _loc2_ = int(_loc1_.arenaModel.memberList.list.length);
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               if(_loc2_ - 1 >= _loc3_)
               {
                  this.uilist[_loc3_].data = _loc1_.arenaModel.memberList.list[_loc3_];
                  if(_loc1_.luckList.isluckPostion(_loc1_.arenaModel.memberList.list[_loc3_].position))
                  {
                     this.uilist[_loc3_].luckIcon.visible = true;
                  }
                  else
                  {
                     this.uilist[_loc3_].luckIcon.visible = false;
                  }
               }
               else
               {
                  this.uilist[_loc3_].reset();
               }
               _loc3_++;
            }
         }
      }
      
      private function addUI() : void
      {
         if(!this.box)
         {
            this.box = new UIBox();
         }
         if(!this.box.parent)
         {
            this.addChild(this.box);
         }
         this.box.lineSpace = 10;
         this.box.rowSpace = 10;
         this.box.styleToLine();
         var _loc1_:uint = 0;
         while(_loc1_ < 5)
         {
            this.uilist.push(new ArenaFighterUI());
            this.box.addChild(this.uilist[_loc1_]);
            _loc1_++;
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

