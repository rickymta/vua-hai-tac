package control.baseAction
{
   import display.RoleModelOfTW;
   import mmo.ui.control.UISprite;
   
   public class WarActionForModifyRoleUI extends AbWarBattleAction
   {
      
      public var rolemodel:RoleModelOfTW;
      
      public var layer:UISprite;
      
      public var addToStage:Boolean;
      
      public function WarActionForModifyRoleUI()
      {
         super();
      }
      
      override public function start() : void
      {
         if(Boolean(this.rolemodel) && Boolean(this.rolemodel.ui))
         {
            if(!this.addToStage)
            {
               this.rolemodel.ui.stop();
            }
            else
            {
               this.rolemodel.isAlive && this.rolemodel.ui && this.rolemodel.ui.resume();
               if(!this.rolemodel.isAlive)
               {
                  this.rolemodel.ui.dispose();
               }
            }
         }
         this.dispatchEndEvt();
      }
      
      override public function reset() : void
      {
         this.layer = null;
         this.rolemodel = null;
         super.reset();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.reset();
      }
   }
}

