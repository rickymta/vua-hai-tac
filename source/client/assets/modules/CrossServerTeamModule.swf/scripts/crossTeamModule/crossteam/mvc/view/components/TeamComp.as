package crossTeamModule.crossteam.mvc.view.components
{
   import crossTeamModule.utils.GL;
   import crossTeamModule.utils.Texture;
   import crossTeamModule.vo.TeamVO;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TeamComp extends UISprite
   {
      
      public static const BTN_JOIN:String = "btnJoinTeamComp";
      
      private var _teamName:Label;
      
      private var _memberNum:Label;
      
      private var _restrictionType:Label;
      
      private var _btnJoin:Button;
      
      private var _joined:Label;
      
      private var _createName:Label;
      
      private var _leaderIcon:Icon;
      
      private var _data:TeamVO;
      
      private var _teamLb:Label;
      
      public function TeamComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin(Texture.BOARD_BG)) as UISkin;
         _loc1_.setSize(220,68);
         this._teamName = addChild(new Label("",TextFormatLib.format_0x00a8ff_14px)) as Label;
         this._teamName.x = 8;
         this._teamName.y = 4;
         this._teamName.width = 85;
         this._teamName.autoSize = "center";
         this._teamLb = addChild(new Label(Globalization.getString("crossServerTeam.1"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this._teamLb.x = 92;
         this._teamLb.y = 4;
         this._createName = addChild(new Label("",TextFormatLib.format_0x00a8ff_14px)) as Label;
         this._createName.x = 130;
         this._createName.y = 4;
         this._memberNum = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this._memberNum.x = 35;
         this._memberNum.y = 40;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.SPLIT_LINE_2)) as UISkin;
         _loc2_.x = 2;
         _loc2_.y = 28;
         _loc2_.width = 200;
         this._btnJoin = addChild(new Button(GL.JOIN,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         this._btnJoin.x = 160;
         this._btnJoin.y = 40;
         this._btnJoin.visible = false;
         this._btnJoin.setTextOffset(0,-1);
         this._btnJoin.name = BTN_JOIN;
         this._joined = addChild(new Label(GL.JOINED,TextFormatLib.format_0xffb932_12px)) as Label;
         this._joined.x = 160;
         this._joined.y = 40;
         this._joined.visible = false;
      }
      
      public function setData(param1:TeamVO) : void
      {
         this._teamName.text = param1.name;
         this._memberNum.text = Globalization.getString("crossServerTeam.21") + param1.memberNum;
         this._createName.text = param1.crossTeamName;
         if(param1.iJoined)
         {
            this._joined.visible = true;
            this._btnJoin.visible = false;
         }
         else
         {
            this._btnJoin.visible = true;
            this._joined.visible = false;
         }
         this._data = param1;
      }
      
      public function get data() : TeamVO
      {
         return this._data;
      }
   }
}

