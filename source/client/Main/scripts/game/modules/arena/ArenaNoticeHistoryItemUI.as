package game.modules.arena
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.text.StyleSheet;
   import game.data.MainData;
   import game.modules.MenuInfo;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ArenaNoticeHistoryItemUI extends UISprite
   {
      
      private var _data:ArenaNoticeData;
      
      private var info:Label;
      
      private var uid:uint;
      
      private var lineEvent:TextEvent;
      
      public function ArenaNoticeHistoryItemUI()
      {
         super();
         this.addUI();
         this.setSize(100,20);
      }
      
      private function addUI() : void
      {
         if(!this.info)
         {
            this.info = new Label(" 挑战时时间 您挑战了 玩家名 您胜利了（或您失败了）排名变化[战报]+[复制战报]",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         }
         this.info.x = 25;
         if(!this.info.parent)
         {
            this.addChild(this.info);
         }
      }
      
      private function removeUI() : void
      {
      }
      
      private function getTimeDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,12,"宋体");
      }
      
      private function getAttackerDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("arena.18"),16772489,12,"宋体");
      }
      
      private function getDefenserDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16777215,12,"宋体");
      }
      
      private function getWinResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,12,"宋体");
      }
      
      private function getPaiMingLabelDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16772489,12,"宋体");
      }
      
      private function getPaiMingDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16759090,12,"宋体");
      }
      
      private function getFailResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16711680,12,"宋体");
      }
      
      public function get data() : ArenaNoticeData
      {
         return this._data;
      }
      
      public function set data(param1:ArenaNoticeData) : void
      {
         var _loc2_:String = null;
         this._data = param1;
         if(this._data == null)
         {
            this._data = new ArenaNoticeData();
         }
         var _loc3_:String = this.getTimeDes(this._data.timeString);
         if(this._data.isAttacker)
         {
            _loc3_ += this.getAttackerDes(Globalization.getString("arena.19"));
            this.uid = this.data.defendid;
            _loc2_ = HTMLForTextField.getHerfTag(this.data.defendName,"event:showInfo");
            _loc2_ = HTMLForTextField.getUnderlineTag(_loc2_);
            _loc3_ += this.getDefenserDes(_loc2_ + ",");
         }
         else
         {
            this.uid = this.data.attackid;
            _loc2_ = HTMLForTextField.getHerfTag(this.data.attackName,"event:showInfo");
            _loc2_ = HTMLForTextField.getUnderlineTag(_loc2_);
            _loc3_ += this.getAttackerDes(_loc2_);
            _loc3_ += this.getDefenserDes(Globalization.getString("arena.19") + ",");
         }
         if(this._data.result)
         {
            if(this._data.isAttacker)
            {
               _loc3_ += this.getWinResultDes(Globalization.getString("arena.20"));
               if(this.data.attackPostion > this.data.defendPostion)
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.21"));
                  _loc3_ += this.getPaiMingDes(this.data.defendPostion.toString());
               }
               else
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
               }
            }
            else
            {
               _loc3_ += this.getFailResultDes(Globalization.getString("arena.23"));
               if(this.data.attackPostion > this.data.defendPostion)
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.24"));
                  _loc3_ += this.getPaiMingDes(this.data.attackPostion.toString());
               }
               else
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
               }
            }
         }
         else
         {
            if(this._data.isAttacker)
            {
               _loc3_ += this.getFailResultDes(Globalization.getString("arena.25"));
            }
            else
            {
               _loc3_ += this.getWinResultDes(Globalization.getString("arena.20")) + "!";
            }
            _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
         }
         var _loc4_:StyleSheet = new StyleSheet();
         _loc4_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc4_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc4_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         this.info.styleSheet = _loc4_;
         this.info.htmlText = _loc3_;
         var _loc5_:StyleSheet = new StyleSheet();
         _loc5_.setStyle("a:link",{
            "color":"#FFB932",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         _loc3_ = HTMLForTextField.getHerfTag(Globalization.getString("arena.26"),"event:playRecord");
         _loc3_ += HTMLForTextField.getHerfTag(Globalization.getString("arena.27"),"event:copy");
         this.info.addEventListener(TextEvent.LINK,this.onShowInfo);
         this.info.addEventListener(MouseEvent.CLICK,this.onClickName);
      }
      
      protected function onClickName(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         if(this.lineEvent)
         {
            this.lineEvent = null;
            _loc2_ = this.info.localToGlobal(new Point(param1.localX,param1.localY));
            _loc3_ = uint(MainData.getInstance().userData.uid);
            if(_loc3_ != this.uid)
            {
               if(this.uid != MainData.getInstance().groupData.roleModle.hid)
               {
                  Menu.hide();
                  MenuInfo.show(_loc2_.x,_loc2_.y,this.uid,[1,2,3,4]);
               }
            }
         }
      }
      
      protected function onShowInfo(param1:TextEvent) : void
      {
         if(param1.text == "showInfo")
         {
            this.lineEvent = param1;
         }
      }
   }
}

