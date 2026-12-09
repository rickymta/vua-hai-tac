package mergeservereventsmodule.mvc.view.components
{
   import flash.events.Event;
   import game.manager.UIManager;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import mergeservereventsmodule.mvc.view.utils.TextureName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.tab.TabButton;
   
   public class MenuComp extends UISprite
   {
      
      public static const MENU_BTN:String = "menuBTN";
      
      private var _btns:Vector.<TabButton>;
      
      private var _selected:TabButton;
      
      public function MenuComp()
      {
         super();
         this._setup();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.GROUP_BG)) as UISkin;
         _loc2_.setSize(150,425);
      }
      
      public function setMenu(param1:Array, param2:Vector.<Vector.<String>>) : void
      {
         var _loc3_:int = int(param1.length);
         this._btns = new Vector.<TabButton>(_loc3_,true);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this._btns[_loc4_] = addChild(new TabButton(param2[param1[_loc4_]][0],UIManager.getMultiUISkin(TextureName.MENU_BTN_BG))) as TabButton;
            this._btns[_loc4_].x = 6;
            this._btns[_loc4_].y = _loc4_ * 42 + 8;
            this._btns[_loc4_].name = MENU_BTN + TextStyle.CHAR_UNDERLINE + param1[_loc4_];
            this._btns[_loc4_].checkTextFormat = TextFormatLib.format_0xFFFFFF_14px;
            this._btns[_loc4_].normalTextFormat = TextFormatLib.format_0xffed89_14px;
            this._btns[_loc4_].offsetY = 8;
            _loc4_++;
         }
         this._selected = this._btns[0];
         this._selected.isCheck = true;
      }
      
      public function get selected() : TabButton
      {
         return this._selected;
      }
      
      public function set selected(param1:TabButton) : void
      {
         this._selected.isCheck = false;
         this._selected.mouseEnabled = true;
         this._selected = param1;
         this._selected.isCheck = true;
         this._selected.mouseEnabled = false;
      }
   }
}

