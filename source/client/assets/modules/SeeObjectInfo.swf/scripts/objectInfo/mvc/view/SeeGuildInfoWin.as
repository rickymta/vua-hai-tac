package objectInfo.mvc.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.manager.UrlManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SeeGuildInfoWin extends PopUpWindow
   {
      
      private var mc:GuildInfoMC;
      
      private var _guide_uid:int;
      
      public function SeeGuildInfoWin(param1:int = 100, param2:int = 100, param3:UISkin = null)
      {
         super(426,294,param3);
         title = Globalization.getString("seeObj.12");
         pane.y -= 5;
         pane.x += 6;
         this.mc = new GuildInfoMC();
         pane.addChild(this.mc);
         this.mc.btn_close.addEventListener(MouseEvent.CLICK,this.closeSelf);
         this.mc.txt_guildhead.addEventListener(MouseEvent.CLICK,this.clickGuildHeadHandler);
      }
      
      private function clickGuildHeadHandler(param1:MouseEvent) : void
      {
         UserBaseInfoGroup.instance.addUserBaseInfo(this._guide_uid,this.mc.txt_guildhead.text);
         var _loc2_:Point = new Point(stage.mouseX + 10,stage.mouseY);
         MenuInfo.show(_loc2_.x,_loc2_.y,this._guide_uid);
      }
      
      private function closeSelf(param1:MouseEvent) : void
      {
         close();
      }
      
      override public function show(param1:Object) : void
      {
         this._guide_uid = param1.president_uid;
         this.mc.txt_guildName.text = param1.name;
         this.mc.txt_group.text = UrlManager.getGroupByID(param1.group_id);
         this.mc.txt_grouprank.text = param1.groupRank;
         this.mc.txt_guildDesc.text = param1.va_info.slogan;
         this.mc.txt_guildhead.htmlText = "<a href=\'event:\'><u>" + param1.presidentUname + "</u></a>";
         this.mc.txt_guildLv.text = param1.guild_level;
         this.mc.txt_guildPersonNum.text = param1.currMemberNum + "/" + param1.maxMemberNum;
         this.mc.txt_worldrank.text = param1.worldRank;
         this.mc.icon.setData(UrlManager.getEmblemUrl(param1.current_emblem_id));
         this.setGroup(param1.group_id);
      }
      
      private function setGroup(param1:int) : void
      {
         switch(param1)
         {
            case Environment.GROUP_WEST:
               this.mc.group_south.visible = false;
               this.mc.group_north.visible = false;
               this.mc.group_west.visible = true;
               break;
            case Environment.GROUP_SOUTH:
               this.mc.group_west.visible = false;
               this.mc.group_north.visible = false;
               this.mc.group_south.visible = true;
               break;
            case Environment.GROUP_NORTH:
               this.mc.group_west.visible = false;
               this.mc.group_south.visible = false;
               this.mc.group_north.visible = true;
         }
      }
      
      override public function dispose() : void
      {
         this.mc.btn_close.removeEventListener(MouseEvent.CLICK,this.closeSelf);
      }
   }
}

