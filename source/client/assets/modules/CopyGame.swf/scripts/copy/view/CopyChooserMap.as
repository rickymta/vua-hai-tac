package copy.view
{
   import copy.events.CopyEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   
   public class CopyChooserMap extends Sprite
   {
      
      private var _ui:Sprite;
      
      private var _copyMCDic:Dictionary;
      
      private const REGEXP:RegExp = /copy_(?P<copyID>\d+)_mc/;
      
      private var _uiReady:Boolean;
      
      private var _guideCID:int = -1;
      
      public function CopyChooserMap()
      {
         super();
      }
      
      public function get uiReady() : Boolean
      {
         return this._uiReady;
      }
      
      public function set uiReady(param1:Boolean) : void
      {
         this._uiReady = param1;
      }
      
      public function setUI(param1:Sprite) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:MovieClip = null;
         var _loc8_:int = 0;
         var _loc9_:Copy = null;
         if(this._ui)
         {
            _loc4_ = [];
            for(_loc5_ in this._copyMCDic)
            {
               _loc4_.push(_loc5_);
            }
            _loc6_ = int(_loc4_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc6_)
            {
               delete this._copyMCDic[_loc4_[_loc3_]];
               _loc3_++;
            }
            this._ui.parent && this._ui.parent.removeChild(this._ui);
         }
         this._ui = param1;
         addChild(this._ui);
         this._copyMCDic = this._copyMCDic || new Dictionary(true);
         var _loc2_:uint = uint(this._ui.numChildren);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc7_ = this._ui.getChildAt(_loc3_) as MovieClip;
            if(_loc7_)
            {
               if(this.REGEXP.test(_loc7_.name))
               {
                  _loc8_ = int(this.REGEXP.exec(_loc7_.name).copyID);
                  _loc9_ = CopyManager.getCopy(_loc8_);
                  _loc7_.doubleClickEnabled = true;
                  _loc7_.addEventListener(MouseEvent.CLICK,this.onClick);
                  _loc7_.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDoubleClick);
                  _loc7_.mouseEnabled = false;
                  _loc7_.setNameAndLevel(_loc9_.name,_loc9_.level.slice(0,_loc9_.level.indexOf("-")));
                  this._copyMCDic[_loc7_] = _loc8_;
               }
            }
            _loc3_++;
         }
         this._uiReady = true;
      }
      
      private function onDoubleClick(param1:MouseEvent) : void
      {
         if(param1.target.enabled == false)
         {
            return;
         }
         dispatchEvent(new CopyEvent(CopyEvent.ENTER_COPY,this._copyMCDic[param1.target]));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target.enabled == false)
         {
            return;
         }
         this.setCopyBtnSelected(this._copyMCDic[param1.target]);
         dispatchEvent(new CopyEvent(CopyEvent.CHANGE_COPY,this._copyMCDic[param1.target]));
      }
      
      public function setCopyBtnSelected(param1:int) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in this._copyMCDic)
         {
            _loc2_.selected = param1 == this._copyMCDic[_loc2_];
         }
      }
      
      public function showGuide(param1:int) : void
      {
         var _loc2_:* = undefined;
         if(this._guideCID == param1)
         {
            return;
         }
         for(_loc2_ in this._copyMCDic)
         {
            if(param1 == this._copyMCDic[_loc2_])
            {
               _loc2_.showGuide();
               _loc2_.parent.addChild(_loc2_);
            }
            else
            {
               _loc2_.hideGuide();
            }
         }
         this._guideCID = param1;
      }
      
      public function hideGuide() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this._copyMCDic)
         {
            _loc1_.hideGuide();
         }
         this._guideCID = -1;
      }
      
      public function refreshCopyProgress(param1:Array) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:String = null;
         for(_loc2_ in this._copyMCDic)
         {
            _loc3_ = this.REGEXP.exec(_loc2_.name).copyID.toString();
            if(param1.indexOf(_loc3_) == -1)
            {
               _loc2_.visible = false;
               _loc2_.mouseEnabled = false;
            }
            else
            {
               _loc2_.visible = true;
               _loc2_.mouseEnabled = true;
            }
         }
      }
   }
}

