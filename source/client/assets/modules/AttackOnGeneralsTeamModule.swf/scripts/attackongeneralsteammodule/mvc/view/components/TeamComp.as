package attackongeneralsteammodule.mvc.view.components
{
   import attackongeneralsteammodule.mvc.model.vo.TeamVO;
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import attackongeneralsteammodule.mvc.view.utils.Texture;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class TeamComp extends UISprite
   {
      
      public static const BTN_JOIN:String = "btnJoinTeamComp";
      
      private var _teamName:Label;
      
      private var _memberNum:Label;
      
      private var _restrictionType:Label;
      
      private var _btnJoin:Button;
      
      private var _joined:Label;
      
      private var _data:TeamVO;
      
      public function TeamComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("AttackOnGeneralsTeamLine")) as UISkin;
         _loc1_.setSize(220,2);
         _loc1_.y = 63;
         this._teamName = addChild(new Label("",TextFormatLib.format_0x19f2fa_12px)) as Label;
         this._teamName.x = 8;
         this._teamName.y = 8;
         this._memberNum = addChild(new Label("",TextFormatLib.format_0x19f2fa_12px)) as Label;
         this._memberNum.x = 170;
         this._memberNum.y = 8;
         var _loc2_:Label = addChild(new Label(GL.TEAM_RESTRICTION,TextFormatLib.format_0xfa4819_12px)) as Label;
         _loc2_.x = 8;
         _loc2_.y = 36;
         this._restrictionType = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._restrictionType.x = 70;
         this._restrictionType.y = 36;
         this._btnJoin = addChild(new Button(GL.JOIN,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         this._btnJoin.x = 160;
         this._btnJoin.y = 36;
         this._btnJoin.visible = false;
         this._btnJoin.setTextOffset(0,-1);
         this._btnJoin.name = BTN_JOIN;
         this._joined = addChild(new Label(GL.JOINED,TextFormatLib.format_0xfa4819_12px)) as Label;
         this._joined.x = 160;
         this._joined.y = 36;
         this._joined.visible = false;
      }
      
      public function setData(param1:TeamVO) : void
      {
         this._teamName.text = param1.name;
         this._memberNum.text = param1.memberNum;
         this._restrictionType.text = param1.type;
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

