package astrolabe.compent
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.data.user.AstrolabeConst;
   import game.manager.UIManager;
   import game.modules.mainUI.component.SpecialImgButton;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class AstrolabeDowerButton extends UISprite
   {
      
      private var _id:int;
      
      private var _state:int;
      
      private var btn:DisplayObject;
      
      private var mountBtn:DisplayObject;
      
      private var textImg:DisplayObject;
      
      private var _open:Boolean = false;
      
      private var _selected:Boolean = false;
      
      private var _mount:Boolean = false;
      
      public function AstrolabeDowerButton(param1:int, param2:Boolean, param3:Point = null)
      {
         super();
         this._id = param1;
         this._open = param2;
         this.btn = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeTrayBtn" + param1),0,0,true);
         this.mountBtn = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeTrayBtnMount" + param1),0,0,true);
         this.mountBtn.visible = false;
         this.textImg = UIManager.getUISkin("AstrolabeTrayBtnText" + param1);
         this.textImg.x = (this.btn as SpecialImgButton).getFirstImgWidth() - (this.textImg as UISkin).getOriginalBitmapData().width >> 1;
         this.textImg.y = (this.btn as SpecialImgButton).getFirstImgHeight() - (this.textImg as UISkin).getOriginalBitmapData().height >> 1;
         this.textImg.x += param3 == null ? 0 : param3.x;
         this.textImg.y += param3 == null ? 0 : param3.y;
         this.addChildAt(this.btn,0);
         this.addChildAt(this.mountBtn,0);
         this.addChild(this.textImg);
      }
      
      public function get mount() : Boolean
      {
         return this._mount;
      }
      
      public function set mount(param1:Boolean) : void
      {
         this._mount = param1;
         this.resetResouceBtn();
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         this._state = param1;
         this.resetResouceBtn();
         this.addChildAt(this.btn,0);
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      private function resetResouceBtn() : void
      {
         if(!this._open)
         {
            this.mouseEnabled = this.mouseChildren = false;
            this.textImg.visible = false;
            return;
         }
         this.mouseEnabled = true;
         this.mouseChildren = true;
         this.textImg.filters = this.btn.filters = null;
         this.textImg.visible = true;
         switch(this._state)
         {
            case AstrolabeConst.NOT_ACTIVE:
               this.mouseChildren = false;
               this.btn.filters = [FilterLib.enbaleFilter];
               this.textImg.filters = [FilterLib.enbaleFilter];
               break;
            case AstrolabeConst.COULD_ACTIVE:
            case AstrolabeConst.HAD_ACTIVE:
         }
         (this.btn as SpecialImgButton).goState(0);
         (this.mountBtn as SpecialImgButton).goState(0);
         if(this._selected)
         {
            this.mouseChildren = false;
            (this.btn as SpecialImgButton).goState(1);
            (this.mountBtn as SpecialImgButton).goState(1);
         }
         this.btn.visible = !this._mount;
         this.mountBtn.visible = this._mount;
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         this.resetResouceBtn();
      }
   }
}

