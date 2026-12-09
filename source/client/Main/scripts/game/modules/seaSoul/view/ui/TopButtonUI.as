package game.modules.seaSoul.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.modules.seaSoul.view.SeaSoulHelpWin;
   import game.modules.seaSoul.view.SeaSoulPreviewWin;
   import game.modules.seaSoul.view.SeaSoulSetWin;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.ImgButton;
   import util.openModule;
   
   public class TopButtonUI extends Sprite
   {
      
      private var _previewBtn:ImgButton;
      
      private var _helpBtn:ImgButton;
      
      private var _setBtn:ImgButton;
      
      private var _partnerBtn:ImgButton;
      
      private var _bagBtn:ImgButton;
      
      private var _exitBtn:ImgButton;
      
      public function TopButtonUI()
      {
         super();
         this._previewBtn = new ImgButton(UIManager.getMultiUISkin("seaSoulPreview"));
         this._previewBtn.y = -2;
         this.addChild(this._previewBtn);
         this._previewBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this._helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this._helpBtn.x = this._previewBtn.width + 8;
         this.addChild(this._helpBtn);
         this._helpBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this._setBtn = new ImgButton(UIManager.getMultiUISkin("setConfig"));
         this._setBtn.x = this._helpBtn.width + this._helpBtn.x + 8;
         this._setBtn.y = -4;
         this.addChild(this._setBtn);
         this._setBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this._partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this._partnerBtn.x = this._setBtn.x + this._setBtn.width + 8;
         this._partnerBtn.y = 2;
         this.addChild(this._partnerBtn);
         this._partnerBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag2"));
         this._bagBtn.x = this._partnerBtn.x + this._partnerBtn.width + 8;
         this.addChild(this._bagBtn);
         this._bagBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this._exitBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._exitBtn.x = this._bagBtn.x + this._bagBtn.width + 8;
         this.addChild(this._exitBtn);
         this._exitBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
      }
      
      private function onBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:SeaSoulPreviewWin = null;
         var _loc4_:SeaSoulHelpWin = null;
         var _loc5_:SeaSoulSetWin = null;
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(!_loc2_)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._previewBtn:
               _loc3_ = new SeaSoulPreviewWin();
               PopUpCenter.addPopUp(SeaSoulPreviewWin.NAME,_loc3_,true,true);
               break;
            case this._helpBtn:
               _loc4_ = new SeaSoulHelpWin();
               PopUpCenter.addPopUp(SeaSoulHelpWin.NAME,_loc4_,true,true);
               break;
            case this._setBtn:
               _loc5_ = new SeaSoulSetWin();
               PopUpCenter.addPopUp(SeaSoulSetWin.NAME,_loc5_,true,true);
               break;
            case this._partnerBtn:
               openModule(ModuleName.module_role_heroesPannel);
               break;
            case this._bagBtn:
               openModule(ModuleName.module_backPack);
               break;
            case this._exitBtn:
               GameScene.closeScene(GameScene.SEA_SOUL);
         }
      }
   }
}

