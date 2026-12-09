package application.view.battleHelp
{
   import application.view.components.BattleGameHelpIcon;
   import battleConfig.BattleNotificationsNames;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.UISkin;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class BattleHelpWindowInnerControler
   {
      
      public var ui:BattleHelpWindow;
      
      public var selectedSkin:UISkin;
      
      private var lastClick:BattleGameHelpIcon;
      
      public function BattleHelpWindowInnerControler()
      {
         super();
      }
      
      public function start() : void
      {
         var _loc1_:Array = null;
         var _loc2_:uint = 0;
         var _loc3_:String = null;
         var _loc4_:UISkin = null;
         if(this.ui)
         {
            _loc1_ = [this.ui.equipIcon,this.ui.tecIcon,this.ui.petIcon,this.ui.gemIcon,this.ui.battleIcon];
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step1))
            {
               this.ui.upEquip.addEventListener(MouseEvent.CLICK,this.onClickUpEquip);
            }
            else
            {
               this.ui.upEquip.visible = false;
               this.upUI(_loc1_,0);
            }
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step12))
            {
               this.ui.upTec.addEventListener(MouseEvent.CLICK,this.onClickUpTec);
            }
            else
            {
               this.ui.upTec.visible = false;
               this.upUI(_loc1_,1);
            }
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step16))
            {
               this.ui.upPet.addEventListener(MouseEvent.CLICK,this.onClickUpPet);
            }
            else
            {
               this.ui.upPet.visible = false;
               this.upUI(_loc1_,2);
            }
            if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step25))
            {
               this.upUI(_loc1_,3);
            }
            this.ui.equipIcon.clickCallBack = this.onMouseClickEquip;
            this.ui.tecIcon.clickCallBack = this.onMouseClickTec;
            this.ui.petIcon.clickCallBack = this.onMouseClickPet;
            this.ui.gemIcon.clickCallBack = this.onMouseClickGem;
            this.ui.battleIcon.clickCallBack = this.onMouseClickBattle;
            _loc2_ = 1;
            _loc3_ = "battleHelp_color_";
            if(this.ui.equipIcon.visible == true)
            {
               _loc4_ = UIManager.getUISkin(_loc3_ + _loc2_);
               _loc4_.x = this.ui.equipIcon.width - _loc4_.width - 2;
               _loc4_.y = 2;
               this.ui.equipIcon.addChild(_loc4_);
               _loc2_++;
            }
            if(this.ui.tecIcon.visible == true)
            {
               _loc4_ = UIManager.getUISkin(_loc3_ + _loc2_);
               _loc4_.x = this.ui.tecIcon.width - _loc4_.width - 2;
               _loc4_.y = 2;
               this.ui.tecIcon.addChild(_loc4_);
               _loc2_++;
            }
            if(this.ui.petIcon.visible == true)
            {
               _loc4_ = UIManager.getUISkin(_loc3_ + _loc2_);
               _loc4_.x = this.ui.petIcon.width - _loc4_.width - 2;
               _loc4_.y = 2;
               this.ui.petIcon.addChild(_loc4_);
               _loc2_++;
            }
            if(this.ui.gemIcon.visible == true)
            {
               _loc4_ = UIManager.getUISkin(_loc3_ + _loc2_);
               _loc4_.x = this.ui.gemIcon.width - _loc4_.width - 2;
               _loc4_.y = 2;
               this.ui.gemIcon.addChild(_loc4_);
               _loc2_++;
            }
            if(this.ui.battleIcon.visible == true)
            {
               _loc4_ = UIManager.getUISkin(_loc3_ + _loc2_);
               _loc4_.x = this.ui.battleIcon.width - _loc4_.width - 2;
               _loc4_.y = 2;
               this.ui.battleIcon.addChild(_loc4_);
               _loc2_++;
            }
            this.ui.closeButton.addEventListener(MouseEvent.CLICK,this.onClickQuit);
            this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.5")) + this.getHtml(Globalization.getString("Globalization.xingdongli"),16775474) + this.getHtml(Globalization.getString("battle.6"));
         }
      }
      
      private function upUI(param1:Array, param2:uint) : void
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:DisplayObject = param1[param2] as DisplayObject;
         if(_loc4_)
         {
            _loc4_.visible = false;
         }
         var _loc5_:int = int(param2);
         while(_loc5_ < _loc3_ - 1)
         {
            (param1[_loc5_ + 1] as DisplayObject).x -= 75;
            _loc5_++;
         }
      }
      
      public function dispose() : void
      {
         this.reset();
      }
      
      private function reset() : void
      {
         if(this.lastClick != null)
         {
            this.lastClick.resetState();
         }
      }
      
      private function getHtml(param1:String, param2:uint = 16772489) : String
      {
         return HTMLForTextField.getFontTag(param1,param2,12,"宋体");
      }
      
      protected function onClickUpTec(param1:MouseEvent) : void
      {
         this.ui.close();
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_CLOSE_RESULT_WINDOW);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ResearchWin,ModuleParams.act_Open));
      }
      
      protected function onClickUpPet(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         this.ui.close();
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_CLOSE_RESULT_WINDOW);
         setTimeout(function():void
         {
            GameScene.enterScene(GameScene.PETFARM);
         },500);
      }
      
      protected function onClickUpEquip(param1:MouseEvent) : void
      {
         this.ui.close();
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_CLOSE_RESULT_WINDOW);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Open));
      }
      
      protected function onClickQuit(param1:MouseEvent) : void
      {
         this.ui.close();
      }
      
      private function onMouseClickEquip() : void
      {
         this.reset();
         this.lastClick = this.ui.equipIcon;
         this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.help.001")) + this.getHtml(Globalization.getString("battle.help.002"),16711680) + this.getHtml(Globalization.getString("battle.help.003")) + this.getHtml(Globalization.getString("battle.help.004"),16711680) + this.getHtml(Globalization.getString("battle.help.005")) + this.getHtml(Globalization.getString("battle.help.006"),16711680) + this.getHtml(Globalization.getString("battle.help.007")) + this.getHtml(Globalization.getString("battle.help.008") + "\n",16711680) + Globalization.getString("battle.help.001") + this.getHtml(Globalization.getString("battle.help.009"),16776960) + this.getHtml(Globalization.getString("battle.help.010")) + this.getHtml(Globalization.getString("battle.help.011"),16776960) + this.getHtml(Globalization.getString("battle.help.012")) + this.getHtml(Globalization.getString("battle.help.013"),16776960) + this.getHtml(Globalization.getString("battle.help.014")) + this.getHtml(Globalization.getString("battle.help.015") + "\n"
         ,16776960) + this.getHtml(Globalization.getString("battle.help.001")) + this.getHtml(Globalization.getString("battle.help.017"),39423) + this.getHtml(Globalization.getString("battle.help.018")) + this.getHtml(Globalization.getString("battle.help.019"),39423) + this.getHtml(Globalization.getString("battle.help.020")) + this.getHtml(Globalization.getString("battle.help.021"),39423) + this.getHtml(Globalization.getString("battle.help.022")) + this.getHtml(Globalization.getString("battle.help.023"),39423);
      }
      
      private function onMouseClickTec() : void
      {
         this.reset();
         this.lastClick = this.ui.tecIcon;
         this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.help.024")) + this.getHtml(Globalization.getString("battle.help.025"),16711680) + this.getHtml(Globalization.getString("battle.help.026"));
      }
      
      private function onMouseClickGem() : void
      {
         this.reset();
         this.lastClick = this.ui.gemIcon;
         this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.help.027")) + this.getHtml(Globalization.getString("battle.help.028"),16711680) + this.getHtml(Globalization.getString("battle.help.029")) + this.getHtml(Globalization.getString("battle.help.030"),16711680) + this.getHtml(Globalization.getString("battle.help.031"));
      }
      
      private function onMouseClickPet() : void
      {
         this.reset();
         this.lastClick = this.ui.petIcon;
         this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.help.032")) + this.getHtml(Globalization.getString("battle.help.033"),16711680) + this.getHtml(Globalization.getString("battle.help.034")) + this.getHtml(Globalization.getString("battle.help.035"),16711680) + this.getHtml(Globalization.getString("battle.help.036"));
      }
      
      private function onMouseClickBattle() : void
      {
         this.reset();
         this.lastClick = this.ui.battleIcon;
         this.ui.speakContent.htmlText = this.getHtml(Globalization.getString("battle.help.037")) + this.getHtml(Globalization.getString("battle.help.038"),16711680) + this.getHtml(Globalization.getString("battle.help.039")) + this.getHtml(Globalization.getString("battle.help.040"),16711680) + this.getHtml("、") + this.getHtml(Globalization.getString("battle.help.041"),16711680) + this.getHtml(Globalization.getString("battle.help.042"));
      }
   }
}

