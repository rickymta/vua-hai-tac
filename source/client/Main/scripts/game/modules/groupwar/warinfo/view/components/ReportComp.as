package game.modules.groupwar.warinfo.view.components
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.warinfo.model.vo.ReportVO;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import util.Globalization;
   import util.TextStyle;
   import util.VectorUtilities;
   
   public class ReportComp extends UISprite
   {
      
      public static const PLAYBACK:String = "playback";
      
      public static const UID:String = "uid";
      
      private var _tabPane:TabPane;
      
      private var _content:Vector.<Sprite>;
      
      private var _sc:Vector.<ScrollPane>;
      
      private var _max:int = 100;
      
      public function ReportComp()
      {
         var _loc3_:int = 0;
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.BLACK_BG)) as UISkin;
         _loc1_.setSize(262,98);
         this._tabPane = addChild(new TabPane([Globalization.getString(GL.REPORT_ALL),Globalization.getString(GL.REPORT_MY)],0,68)) as TabPane;
         this._tabPane.x = 2;
         this._tabPane.y = 28;
         this._tabPane.showbg(null,258,-4);
         this._content = VectorUtilities.getFixedSprite([new Sprite(),new Sprite()]);
         var _loc2_:int = 2;
         this._sc = new Vector.<ScrollPane>(_loc2_,true);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._sc[_loc3_] = new ScrollPane(248,66);
            this._sc[_loc3_].x = 2;
            this._sc[_loc3_].y = 2;
            this._sc[_loc3_].addToPane(this._content[_loc3_]);
            this._content[_loc3_].y = 3;
            this._tabPane.addToTab(this._sc[_loc3_],_loc3_);
            _loc3_++;
         }
      }
      
      public function setOldALLReport(param1:Vector.<ReportVO>, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1.length)
         {
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               this.setReport(param1[_loc4_],param2);
               _loc4_++;
            }
         }
      }
      
      public function setReport(param1:ReportVO, param2:int) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         if(param1.winnerId == param2 || param1.loserId == param2)
         {
            _loc7_ = 1;
         }
         _loc5_ = _loc7_;
         while(_loc5_ > -1)
         {
            _loc4_ = this._content[_loc5_].numChildren;
            if(_loc4_ > this.max * 2)
            {
               _loc6_ = int(_loc4_ - 1);
               while(_loc6_ > this.max)
               {
                  this._content[_loc5_].removeChildAt(0);
                  _loc6_--;
               }
               _loc4_ = this._content[_loc5_].numChildren;
               this._content[_loc5_].getChildAt(0).y = 0;
               _loc6_ = 1;
               while(_loc6_ < _loc4_)
               {
                  _loc3_ = this._content[_loc5_].getChildAt(_loc6_ - 1);
                  this._content[_loc5_].getChildAt(_loc6_).y = _loc3_.y + _loc3_.height;
                  _loc6_++;
               }
            }
            this._addReport(_loc5_,param1,param2);
            _loc5_--;
         }
      }
      
      private function _addReport(param1:int, param2:ReportVO, param3:int) : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc15_:Sprite = null;
         var _loc16_:String = null;
         var _loc4_:Sprite = this._content[param1].addChild(new Sprite()) as Sprite;
         var _loc5_:String = "FFFFFF";
         var _loc6_:String = "00FF00";
         if(param2.winnerType)
         {
            _loc8_ = param2.winnerName;
         }
         else
         {
            _loc8_ = _loc7_ = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,UID + TextStyle.CHAR_UNDERLINE + param2.winnerId + TextStyle.CHAR_UNDERLINE + param2.winnerName).replace(TextStyle.R_COLOR,_loc5_).replace(TextStyle.R_NAME,param2.winnerName);
         }
         var _loc9_:Boolean = param2.winnerId == param3;
         if(param2.loserType)
         {
            _loc11_ = param2.loserName;
         }
         else
         {
            _loc11_ = _loc10_ = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,UID + TextStyle.CHAR_UNDERLINE + param2.loserId + TextStyle.CHAR_UNDERLINE + param2.loserName).replace(TextStyle.R_COLOR,_loc5_).replace(TextStyle.R_NAME,param2.loserName);
         }
         var _loc12_:Boolean = param2.loserId == param3;
         if(param1 == 0)
         {
            if(_loc9_)
            {
               _loc8_ = TextStyle.FONT_RED_START + param2.winnerName + TextStyle.FONT_END;
            }
            if(_loc12_)
            {
               _loc11_ = TextStyle.FONT_RED_START + param2.loserName + TextStyle.FONT_END;
            }
         }
         else if(param1 == 1)
         {
            if(_loc9_)
            {
               _loc8_ = "<font color=\'#FFED89\'>" + Globalization.getString(GL.YOU) + "</font>";
            }
            if(_loc12_)
            {
               _loc11_ = "<font color=\'#FFED89\'>" + Globalization.getString(GL.YOU) + "</font>";
            }
         }
         var _loc13_:String = TextStyle.P_START + _loc8_ + "<font color=\'#" + _loc6_ + "\'>" + Globalization.getString(GL.DEFEAT) + "</font>" + _loc11_ + TextStyle.P_END;
         _loc4_.addChild(TextStyle.createFieldHTMLText(new <String>[_loc13_,TextStyle.LINK_CSS],190,0,0,0,TextStyle.INIT_REPORT_CSS));
         if(param2.brid)
         {
            _loc16_ = TextStyle.LINK_NAME.replace(TextStyle.R_DATA,PLAYBACK + TextStyle.CHAR_UNDERLINE + param2.brid).replace(TextStyle.R_COLOR,"00FF00").replace(TextStyle.R_NAME,Globalization.getString(GL.PLAYBACK));
            _loc4_.addChild(TextStyle.createFieldHTMLText(new <String>[_loc16_,TextStyle.LINK_CSS],40,20,194));
         }
         var _loc14_:int = this._content[param1].numChildren;
         if(_loc14_ > 1)
         {
            _loc15_ = this._content[param1].getChildAt(_loc14_ - 2) as Sprite;
            _loc4_.y = _loc15_.y + _loc15_.height;
         }
         this._sc[param1].nowUpdateUI();
         this._sc[param1].scrollTo(1);
      }
      
      public function get tabPane() : TabPane
      {
         return this._tabPane;
      }
      
      public function get max() : int
      {
         return this._max;
      }
      
      public function set max(param1:int) : void
      {
         this._max = param1;
      }
   }
}

