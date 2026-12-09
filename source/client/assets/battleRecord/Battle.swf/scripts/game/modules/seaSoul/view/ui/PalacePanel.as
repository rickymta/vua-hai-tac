package game.modules.seaSoul.view.ui
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.seaSoul.SeaSoulData;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.view.component.PalaceItemMc;
   import mmo.ui.control.UISkin;
   
   public class PalacePanel extends Sprite
   {
      
      private var _palaceMcArr:Array = [];
      
      private var _selectSonPalaceMc:PalaceItemMc;
      
      private var _isCanClick:Boolean = true;
      
      public var selectSonPalace:Function;
      
      public var palaceUpgrade:Function;
      
      private var _index:int = 0;
      
      private var _palaceIds:Array;
      
      public function PalacePanel()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc3_:PalaceItemMc = null;
         var _loc1_:UISkin = UIManager.getUISkin("palaceListBg");
         this.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < SeaSoulManager.SONPALACE_MAX)
         {
            _loc3_ = new PalaceItemMc();
            _loc3_.x = 15;
            _loc3_.y = 8 + _loc2_ * 43;
            _loc3_.buttonMode = true;
            this.addChild(_loc3_);
            this._palaceMcArr.push(_loc3_);
            _loc3_.addEventListener(MouseEvent.CLICK,this.onPalaceClick);
            _loc2_++;
         }
      }
      
      private function onPalaceClick(param1:MouseEvent) : void
      {
         if(!this._isCanClick)
         {
            return;
         }
         var _loc2_:int = PalaceItemMc(param1.target).id;
         var _loc3_:SeaSoulData = MainData.getInstance().seaSoulData;
         if(_loc3_.allOpenPalaceIds.indexOf(_loc2_) != -1 || _loc2_ == _loc3_.curPalaceId)
         {
            this.selectSonPalace && this.selectSonPalace(_loc2_);
            this.selectTarget(PalaceItemMc(param1.target));
         }
         else
         {
            this.palaceUpgrade && this.palaceUpgrade(_loc2_);
         }
      }
      
      private function selectTarget(param1:PalaceItemMc) : void
      {
         if(this._selectSonPalaceMc)
         {
            this._selectSonPalaceMc.setBg(false);
         }
         param1.setBg(true);
         this._selectSonPalaceMc = param1;
      }
      
      private function playEffect(param1:int) : void
      {
         var mc:PalaceItemMc = null;
         var palaceId:int = param1;
         mc = this._palaceMcArr[this._index];
         TweenLite.to(mc,0.1,{"onComplete":function():void
         {
            var _loc1_:* = _index == 0 ? 2 : 0;
            mc.setData(palaceId,_loc1_,_index);
            if(_index + 1 < _palaceMcArr.length)
            {
               var _loc3_:int = int(_index + 1);
               _index = _loc3_;
               playEffect(_palaceIds[_index]);
            }
            else
            {
               selectTarget(_palaceMcArr[0]);
               dispatchEvent(new Event(SeaSoulManager.END_PLAY));
            }
         }});
      }
      
      public function updatePalacePanel(param1:int, param2:Boolean = false) : void
      {
         var _loc9_:int = 0;
         var _loc10_:PalaceItemMc = null;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:PalaceInfo = null;
         var _loc3_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc4_:int = _loc3_.curBigPalaceId;
         var _loc5_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(param1);
         var _loc6_:Array = _loc5_.palaceIds;
         var _loc7_:int = int(this._palaceMcArr.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = int(_loc6_[_loc8_]);
            _loc10_ = this._palaceMcArr[_loc8_];
            _loc11_ = 0;
            if(param1 != _loc4_)
            {
               _loc11_ = 1;
               if(_loc8_ == 0)
               {
                  this.selectTarget(_loc10_);
               }
            }
            else
            {
               _loc12_ = _loc3_.openPalaceIds;
               if(_loc12_.indexOf(_loc9_) != -1)
               {
                  _loc11_ = 1;
                  _loc13_ = SeaSoulManager.getPalaceInfoById(_loc9_);
                  if(_loc13_.nextPalaceId == 0)
                  {
                     this.selectTarget(_loc10_);
                  }
               }
               else if(_loc3_.curPalaceId == _loc9_)
               {
                  _loc11_ = 2;
                  this.selectTarget(_loc10_);
               }
            }
            _loc10_.setData(_loc9_,_loc11_,_loc8_);
            if(Boolean(this._selectSonPalaceMc) && param2)
            {
               this._selectSonPalaceMc.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc8_++;
         }
      }
      
      public function graduallyLockPalace() : void
      {
         this.dispatchEvent(new Event(SeaSoulManager.START_PLAY));
         this._index = 0;
         var _loc1_:int = MainData.getInstance().seaSoulData.curBigPalaceId;
         var _loc2_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(_loc1_);
         this._palaceIds = _loc2_.palaceIds;
         this.playEffect(this._palaceIds[this._index]);
      }
      
      public function set isCanClick(param1:Boolean) : void
      {
         this._isCanClick = param1;
      }
   }
}

