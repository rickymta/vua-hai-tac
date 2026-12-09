package warena.MVC.view.component.challenge
{
   import game.mvc.AppFacade;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.model.ArenaFighterModel;
   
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
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc3_ != null)
         {
            _loc1_ = int(_loc3_.arenaModel.memberList.list.length);
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               if(_loc1_ - 1 >= _loc2_)
               {
                  this.uilist[_loc2_].data = _loc3_.arenaModel.memberList.list[_loc2_];
                  if(_loc3_.luckList.isluckPostion(_loc3_.arenaModel.memberList.list[_loc2_].position))
                  {
                     this.uilist[_loc2_].luckIcon.visible = true;
                  }
                  else
                  {
                     this.uilist[_loc2_].luckIcon.visible = false;
                  }
               }
               else
               {
                  this.uilist[_loc2_].reset();
               }
               _loc2_++;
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
         this.box.rowSpace = 17;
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

