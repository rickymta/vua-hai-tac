package game.modules.seaSoul.view.component
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.button.Button;
   
   public class PalaceNavigate extends Sprite
   {
      
      private var _palaceName:Icon;
      
      private var _preBtn:Button;
      
      private var _nextBtn:Button;
      
      private var _upgradeMc:MovieClip;
      
      private var _selectPalaceId:int;
      
      private var _isCanClick:Boolean = true;
      
      public var palaceChangeFun:Function;
      
      public var upgradeHandler:Function;
      
      public function PalaceNavigate()
      {
         super();
         this._preBtn = new Button("",null,23,UIManager.getMultiUISkin("bigPalaceLeft"));
         this.addChild(this._preBtn);
         this._preBtn.enabled = false;
         this._preBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._palaceName = new Icon();
         this._palaceName.x = 36;
         this._palaceName.y = -5;
         this.addChild(this._palaceName);
         this._nextBtn = new Button("",null,23,UIManager.getMultiUISkin("bigPalaceRight"));
         this._nextBtn.x = 132;
         this.addChild(this._nextBtn);
         this._nextBtn.enabled = false;
         this._nextBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._upgradeMc = AssetManager.getMc("SeaPalaceUpgrade");
         this._upgradeMc.x = 150;
         this._upgradeMc.y = 20;
         this._upgradeMc.buttonMode = true;
         this.addChild(this._upgradeMc);
         this._upgradeMc.gotoAndStop(1);
         this._upgradeMc.visible = false;
         this._upgradeMc.addEventListener(MouseEvent.CLICK,this.onUpgradeClick);
      }
      
      private function onUpgradeClick(param1:MouseEvent) : void
      {
         this.upgradeHandler && this.upgradeHandler();
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         if(!this._isCanClick)
         {
            return;
         }
         var _loc2_:Button = param1.target as Button;
         if(!_loc2_)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._preBtn:
               --this._selectPalaceId;
               break;
            case this._nextBtn:
               ++this._selectPalaceId;
         }
         var _loc3_:Boolean = false;
         if(MainData.getInstance().seaSoulData.canUpgradeBigPalace && this._selectPalaceId == MainData.getInstance().seaSoulData.curBigPalaceId)
         {
            _loc3_ = true;
         }
         this.setUpgradeBtn(_loc3_);
         this.updatePalaceName(this._selectPalaceId);
         this.palaceChangeFun && this.palaceChangeFun(this._selectPalaceId);
      }
      
      public function updatePalaceName(param1:int) : void
      {
         this._selectPalaceId = param1;
         var _loc2_:int = this._selectPalaceId - 1;
         var _loc3_:int = this._selectPalaceId + 1;
         var _loc4_:Array = MainData.getInstance().seaSoulData.openBigPalaceIds;
         this._preBtn.enabled = _loc4_.indexOf(_loc2_) != -1 ? true : false;
         this._nextBtn.enabled = _loc4_.indexOf(_loc3_) != -1 ? true : false;
         var _loc5_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(this._selectPalaceId);
         var _loc6_:String = UrlManager.getSeasoulPalaceUrl(_loc5_.palaceImgUrl);
         this._palaceName.setData(_loc6_);
      }
      
      public function setUpgradeBtn(param1:Boolean) : void
      {
         this._upgradeMc.visible = param1;
         if(param1)
         {
            this._upgradeMc.gotoAndPlay(1);
         }
         else
         {
            this._upgradeMc.gotoAndStop(1);
         }
      }
      
      public function get selectPalaceId() : int
      {
         return this._selectPalaceId;
      }
      
      public function set selectPalaceId(param1:int) : void
      {
         this._selectPalaceId = param1;
      }
      
      public function set isCanClick(param1:Boolean) : void
      {
         this._isCanClick = param1;
      }
   }
}

