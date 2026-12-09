package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.ScaleWindow;
   
   public class ManlySucWindow extends ScaleWindow
   {
      
      public static const NAME:String = "ManlySucWindow";
      
      public var ok:Button;
      
      public var stand:HeroStandAnimationWithToolTip;
      
      public var skin:UISkin;
      
      private var roleStandMC:MovieClip;
      
      private var roleStandMCBottom:MovieClip;
      
      private var skinStr:String;
      
      private var timer:Timer;
      
      public function ManlySucWindow(param1:String = "")
      {
         super(UIManager.getUISkin("hero_soul_transfer_line_back"));
         this.skinStr = param1;
         if(param1 != "")
         {
            this.skinStr = param1;
         }
         else
         {
            this.skinStr = "ManlySucTitle";
         }
         this.setSize(212,337);
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.ok = new Button(HeroSoulTansferStringConst.soulTransfer_3,null,120,UIManager.getMultiUISkin("button_big"));
         this.ok.x = 67;
         this.ok.y = 340;
         this.ok.width = 76;
         this.ok.height = 30;
         this.addChild(this.ok);
         this.ok.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.stand = new HeroStandAnimationWithToolTip();
         this.stand.x = 46;
         this.stand.y = 62;
         this.skin = UIManager.getUISkin(this.skinStr);
         this.skin.x = -76;
         this.skin.y = -60;
         this.addChild(this.skin);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         this.stand = null;
         this.ok = null;
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:int = int(param1);
         if(Boolean(this.roleStandMC) && Boolean(this.roleStandMC.parent))
         {
            this.roleStandMC.parent.removeChild(this.roleStandMC);
         }
         if(Boolean(this.roleStandMCBottom) && Boolean(this.roleStandMCBottom.parent))
         {
            this.roleStandMCBottom.parent.removeChild(this.roleStandMCBottom);
         }
         if(Boolean(this.stand) && Boolean(this.stand.parent))
         {
            this.stand.parent.removeChild(this.stand);
         }
         this.stand = new HeroStandAnimationWithToolTip();
         this.stand.x = 46;
         this.stand.y = 62;
         if(_loc2_ == MainData.getInstance().groupData.roleModle.htid)
         {
            _loc3_ = MainData.getInstance().userData.imageDress;
            if(Boolean(_loc3_) && _loc3_.length > 0)
            {
               _loc4_ = _loc3_[0].template_id;
               _loc5_ = HeroImageDressADT.getImageDressMaterial(int(_loc4_),_loc2_);
               if(_loc5_ == "")
               {
                  this.stand.refresh(_loc2_);
               }
               else
               {
                  this.stand.refreshWithSWFName(_loc5_,_loc2_);
               }
            }
            else
            {
               this.stand.refresh(_loc2_);
            }
            this.roleStandMC = new MovieClip();
            this.roleStandMC = AssetManager.getMc("roleManlyEffect" + MainData.getInstance().groupData.roleModle.territoryLv);
            this.roleStandMC.x = this.stand.x + 60;
            this.roleStandMC.y = this.stand.y + 200;
            this.roleStandMC.mouseEnabled = false;
            this.roleStandMCBottom = new MovieClip();
            this.roleStandMCBottom = AssetManager.getMc("roleManlyEffect" + MainData.getInstance().groupData.roleModle.territoryLv + "_bottom");
            this.roleStandMCBottom.x = this.stand.x + 60;
            this.roleStandMCBottom.y = this.stand.y + 200;
            this.roleStandMCBottom.mouseEnabled = false;
            addChild(this.roleStandMCBottom);
            this.addChild(this.stand);
            addChild(this.roleStandMC);
         }
         else
         {
            this.stand.refresh(_loc2_);
            this.addChild(this.stand);
         }
         super.show(param1);
      }
      
      override public function get posWidth() : Number
      {
         return 212;
      }
      
      override public function get posHeight() : Number
      {
         return 337;
      }
   }
}

