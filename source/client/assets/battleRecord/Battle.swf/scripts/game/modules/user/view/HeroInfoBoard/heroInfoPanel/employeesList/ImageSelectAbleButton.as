package game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class ImageSelectAbleButton extends Button
   {
      
      protected var selectSkin:UISkin;
      
      private var _selected:Boolean;
      
      protected var _tid:uint;
      
      private var imgURL:String;
      
      private var _image:Bitmap;
      
      private var _selectedAble:Boolean = true;
      
      public var selectedChangeCallBack:Function;
      
      public var imageURLgetter:Function;
      
      public var data:Object;
      
      public var autoRefreshImgPostion:Boolean = true;
      
      private var selsectSkinName:String = "list_select";
      
      private var button_skin_name:String = "batlleHeroHead";
      
      public function ImageSelectAbleButton(param1:uint = 0, param2:String = "list_select", param3:String = "batlleHeroHead")
      {
         this._tid = param1;
         this.selsectSkinName = param2;
         this.button_skin_name = param3;
         this.selectSkin = UIManager.getUISkin(this.selsectSkinName);
         this.selectSkin.x = 1;
         this.selectSkin.y = 1;
         this.selectSkin.width = 48;
         this.selectSkin.height = 48;
         this.selectSkin.visible = false;
         super("",null,50,UIManager.getMultiUISkin(this.button_skin_name));
         this._image = new Bitmap();
         this.addChild(this._image);
         if(this.numChildren > 2)
         {
            this.addChildAt(this.selectSkin,1);
         }
         else
         {
            this.addChild(this.selectSkin);
         }
         this.addEventListener(MouseEvent.CLICK,this.onClick);
         if(this._tid > 0)
         {
            this.loadHeadImg();
         }
      }
      
      private function loadHeadImg() : void
      {
         if(this._image)
         {
            if(this.imageURLgetter == null)
            {
               this.imgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(this.tid);
               this.imgURL = UrlManager.getHeroUrl(this.imgURL);
            }
            else
            {
               this.imgURL = this.imageURLgetter(this._tid);
            }
            if(this.imgURL != null && this.imgURL != "")
            {
               if(Core.dataLib.chkData(this.imgURL))
               {
                  this._image.bitmapData = Core.dataLib.getImgData(this.imgURL);
                  this.refreshImgPosition();
                  this.refreshSelectSkinIndex();
               }
               else
               {
                  Core.dataLib.load([this.imgURL],this.onImgLoadComplete);
               }
            }
            else
            {
               this._image.bitmapData = null;
            }
         }
      }
      
      private function onImgLoadComplete() : void
      {
         if(this._tid > 0)
         {
            if(this._image != null)
            {
               this._image.bitmapData = Core.dataLib.getImgData(this.imgURL);
            }
            if(this.autoRefreshImgPostion)
            {
               this.refreshImgPosition();
            }
            this.refreshSelectSkinIndex();
         }
      }
      
      private function refreshImgPosition() : void
      {
         if(this._image != null && this._image.bitmapData != null)
         {
            if(this._image.width != this.skinArr[0].width)
            {
               this._image.x = (this.skinArr[0].width - this._image.width) / 2;
            }
            if(this._image.height != this.skinArr[0].height)
            {
               this._image.y = (this.skinArr[0].height - this._image.height) / 2;
            }
         }
      }
      
      private function refreshSelectSkinIndex() : void
      {
         if(this.selectSkin)
         {
            if(this.selectSkin.parent)
            {
               this.setChildIndex(this.selectSkin,1);
            }
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this._selected = !this._selected;
         if(this._selectedAble)
         {
            this.selectSkin.visible = this._selected;
         }
         if(this.selectedChangeCallBack != null)
         {
            this.selectedChangeCallBack(this);
         }
      }
      
      public function hideSkin() : void
      {
         if(this.skin)
         {
            this.skin.visible = false;
         }
      }
      
      public function showSkin() : void
      {
         if(this.skin)
         {
            this.skin.visible = true;
         }
      }
      
      public function reset() : void
      {
         this._selected = false;
         if(this.selectSkin)
         {
            this.selectSkin.visible = false;
         }
      }
      
      public function removeImage() : void
      {
         if(this._image != null)
         {
            this._tid = 0;
            this._image.bitmapData = null;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.data = null;
         this.filters = [];
         this.removeEventListener(MouseEvent.CLICK,this.onClick);
         this.selectedChangeCallBack = null;
         this.imageURLgetter = null;
         if(this._image != null)
         {
            this._image.filters = [];
            this._image.bitmapData = null;
            this._image = null;
         }
         if(this.selectSkin != null)
         {
            this.selectSkin = null;
         }
         this._tid = 0;
      }
      
      public function get tid() : uint
      {
         return this._tid;
      }
      
      public function set tid(param1:uint) : void
      {
         if(this._tid != param1)
         {
            this._tid = param1;
            this.loadHeadImg();
         }
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(this._selected != param1)
         {
            this._selected = param1;
            this.selectSkin.visible = this._selected;
         }
      }
      
      public function get selectedAble() : Boolean
      {
         return this._selectedAble;
      }
      
      public function set selectedAble(param1:Boolean) : void
      {
         this._selectedAble = param1;
         if(this._selectedAble == false)
         {
            this.reset();
         }
      }
      
      public function get image() : Bitmap
      {
         return this._image;
      }
   }
}

