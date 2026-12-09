package application.view.battleResult
{
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import model.HeroBattleRewardData;
   
   public class BattleResultHeroImgList extends UISprite
   {
      
      private var list:Vector.<BattleResultHeroImg>;
      
      private var container:UIBox;
      
      private var title:Label;
      
      private var useAnimation:Boolean;
      
      public function BattleResultHeroImgList()
      {
         super();
         this.addUI();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function refresh(param1:Vector.<HeroBattleRewardData>, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         this.useAnimation = param2;
         if(param1)
         {
            _loc4_ = int(param1.length);
            this.container.dispose();
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               if(!param3)
               {
                  _loc5_ = new BattleResultHeroImg();
                  this.container.rowSpace = 15;
               }
               else
               {
                  _loc5_ = new BattleResultStrongWorldHeroImg();
                  this.container.rowSpace = 8;
               }
               _loc5_.useAnimation = param2;
               _loc5_.mouseEnabled = false;
               _loc5_.mouseChildren = false;
               this.container.addChild(_loc5_);
               _loc5_.data = param1[_loc6_];
               _loc6_++;
            }
            this.container.refresh();
         }
      }
      
      private function refreshUI() : void
      {
         if(this.container)
         {
            this.container.refresh();
         }
         if(this.list)
         {
            this.list.length = 0;
         }
      }
      
      private function addUI() : void
      {
         if(!this.container)
         {
            this.container = new UIBox();
            this.container.styleToLine(3);
            this.container.rowSpace = 15;
            this.container.lineSpace = 10;
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

