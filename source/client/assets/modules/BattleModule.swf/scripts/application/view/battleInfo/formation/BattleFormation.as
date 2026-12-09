package application.view.battleInfo.formation
{
   import flash.display.Bitmap;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import sourceManager.SourceManager;
   
   public class BattleFormation extends UISprite
   {
      
      public static const LEFT:uint = 1;
      
      public static const RIGHT:uint = 2;
      
      private var _list:Vector.<BattleFormationGrid>;
      
      private var _formationId:uint;
      
      private var _direction:uint;
      
      private var _fName:Label;
      
      private var _formationName:String;
      
      private var _gridContainer:UIBox;
      
      private var _background:Bitmap;
      
      private var _labelSkin:UISkin;
      
      private const gridNumber:uint = 3;
      
      private const length:uint = 22;
      
      private var _isGc:Boolean = false;
      
      public function BattleFormation(param1:String, param2:uint = 2)
      {
         super();
         this.isLive = false;
         this._formationName = param1;
         this._direction = param2;
         this._background = new Bitmap();
         this.addChild(this._background);
         this._gridContainer = new UIBox();
         this._fName = new Label("",new TextFormat("宋体",12,16759090,null,null,null,null,null,"center"),[new GlowFilter(2565927,1,2,2,1000)]);
         this._fName.width = 65;
         this._fName.y = 70;
         this._labelSkin = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_FORMATION_NAME_BG_SKIN);
         this._labelSkin.y = 69;
         this._labelSkin.width = this._background.width;
         this._labelSkin.height = this._background.height;
         this.addChildAt(this._labelSkin,0);
         this.addChild(this._fName);
         this.addChild(this._gridContainer);
         this._gridContainer.topSpace = 3;
         this._gridContainer.leftSpace = 3;
         this._gridContainer.rowSpace = 5;
         this._gridContainer.lineSpace = 5;
         this._gridContainer.styleToRow(3);
         this.formationName = this._formationName;
         this.createGrid();
      }
      
      public function showBoxID() : void
      {
      }
      
      private function complete_Handler() : void
      {
         var _loc1_:String = null;
         if(this._isGc)
         {
            return;
         }
         if(Boolean(this.parent) && Boolean(this.stage))
         {
            _loc1_ = UrlManager.getArenaUrl("battle_formationBG.png");
            this._background.bitmapData = Core.dataLib.getImgData(_loc1_);
            this._labelSkin.width = this._background.width;
            this._labelSkin.height = this._fName.getBounds(this).height + 2;
            this._fName.x = Math.abs(this._background.width - this._fName.getBounds(this).width) / 2;
         }
      }
      
      private function createGrid() : void
      {
         if(this._direction == RIGHT)
         {
            this.createByRight();
         }
         else
         {
            this.createByLeft();
         }
         var _loc1_:String = UrlManager.getArenaUrl("battle_formationBG.png");
         if(Core.dataLib.chkData(_loc1_))
         {
            this._background.bitmapData = Core.dataLib.getImgData(_loc1_);
            this._labelSkin.width = this._background.width;
            this._labelSkin.height = this._fName.getBounds(this).height + 2;
            this._fName.x = Math.abs(this._background.width - this._fName.getBounds(this).width) / 2;
         }
         else
         {
            Core.dataLib.load([_loc1_],this.complete_Handler);
         }
      }
      
      private function createByRight() : void
      {
         var _loc3_:BattleFormationGrid = null;
         var _loc4_:int = 0;
         this._list = new Vector.<BattleFormationGrid>();
         var _loc1_:uint = this.gridNumber * this.gridNumber;
         var _loc2_:* = int(this.gridNumber - 1);
         while(_loc2_ >= 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this.gridNumber)
            {
               _loc3_ = new BattleFormationGrid(_loc2_ * this.gridNumber + _loc4_ + 1);
               this._list.push(_loc3_);
               this._gridContainer.addChild(_loc3_);
               _loc4_++;
            }
            _loc2_--;
         }
      }
      
      private function createByLeft() : void
      {
         var _loc3_:BattleFormationGrid = null;
         var _loc4_:int = 0;
         this._list = new Vector.<BattleFormationGrid>();
         var _loc1_:uint = this.gridNumber * this.gridNumber;
         var _loc2_:uint = 0;
         while(_loc2_ < this.gridNumber)
         {
            _loc4_ = 0;
            while(_loc4_ < this.gridNumber)
            {
               _loc3_ = new BattleFormationGrid(_loc2_ * this.gridNumber + _loc4_ + 1);
               this._list.push(_loc3_);
               this._gridContainer.addChild(_loc3_);
               _loc4_++;
            }
            _loc2_++;
         }
      }
      
      public function indexGridByid(param1:uint) : BattleFormationGrid
      {
         var _loc2_:uint = this._list.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._list[_loc3_].gid == param1)
            {
               return this._list[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._isGc = true;
      }
      
      public function reset() : void
      {
         var _loc1_:int = int(this._list.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(this._list[_loc2_].uid > 0)
            {
               this._list[_loc2_].circleToHealthState();
            }
            _loc2_++;
         }
      }
      
      public function set formationName(param1:String) : void
      {
         this._formationName = param1;
         if(this._fName)
         {
            this._fName.text = this._formationName;
         }
         if(this._fName.text == null || this._fName.text == "")
         {
            this._labelSkin.visible = false;
         }
         else if(!this._labelSkin.visible)
         {
            this._labelSkin.visible = true;
         }
      }
   }
}

